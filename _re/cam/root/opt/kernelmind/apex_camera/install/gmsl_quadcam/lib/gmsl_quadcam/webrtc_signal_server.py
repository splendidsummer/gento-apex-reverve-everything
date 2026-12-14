#!/usr/bin/env python3
"""WebRTC signaling server — Python port of signal-server_npm/signal-server/server.js"""

import asyncio
import json
import re
import sys
import time
import os

import rclpy
from rclpy.node import Node

try:
    import websockets
    import websockets.exceptions
except ImportError:
    sys.exit(
        "ERROR: 'websockets' package is required. "
        "Install or repair the gento-apex package, which bundles websockets 10.4."
    )

# Message IDs — must match C++ client constants
ID_CLIENT_TO_SIGNAL_LOGIN     = 212
ID_CLIENT_TO_SIGNAL_PUBLISH   = 216
ID_CLIENT_TO_SIGNAL_SUBSCRIBE = 217
ID_CLIENT_TO_SIGNAL_MESSAGE   = 215

ID_SIGNAL_TO_CLIENT_LOGIN     = 318
ID_SIGNAL_TO_CLIENT_PUBLISH   = 320
ID_SIGNAL_TO_CLIENT_SUBSCRIBE = 321
ID_SIGNAL_TO_CLIENT_MESSAGE   = 319
ID_SIGNAL_TO_CLIENT_SUBSCRIBER_DISCONNECTED = 322

CODE_SUCCESS = 0
CODE_READY   = 1
CODE_ERROR   = -1
DEBUG_SIGNAL = os.environ.get("GMSL_WEBRTC_SIGNAL_DEBUG", "0").lower() in ("1", "true", "yes")

_next_id = 0
clients: dict  = {}   # conn_id -> client dict
channels: dict = {}   # channel_id -> {'publisher': conn_id, 'subscriber': conn_id|None}


def _generate_id() -> str:
    global _next_id
    _next_id += 1
    return f"conn_{_next_id}_{int(time.time() * 1000)}"


async def _send(client: dict, payload: dict) -> None:
    ws = client.get('ws')
    if ws is None:
        return
    try:
        if hasattr(ws, 'open'):
            # websockets < 11
            if ws.open:
                await ws.send(json.dumps(payload))
        else:
            # websockets >= 11 uses ws.state
            from websockets.connection import State
            if ws.state is State.OPEN:
                await ws.send(json.dumps(payload))
    except Exception as exc:
        print(
            f"[SEND-ERROR] peer={client.get('peer_name') or client.get('id')} "
            f"message_id={payload.get('message_id')} error={exc}", flush=True)


async def _send_error(client: dict, msg_id: int, reason: str) -> None:
    await _send(client, {'message_id': msg_id, 'code': CODE_ERROR, 'reason': reason})
    print(f'[ERROR] {reason}', flush=True)


async def _handle_login(client: dict, msg: dict) -> None:
    peer_name = msg.get('peer_name') or f"anon_{client['id'][:6]}"
    client['peer_name'] = peer_name
    await _send(client, {'message_id': ID_SIGNAL_TO_CLIENT_LOGIN, 'code': CODE_SUCCESS})


async def _handle_publish(client: dict, msg: dict) -> None:
    raw_channel_id = msg.get('channel_id')
    if raw_channel_id is None or str(raw_channel_id).strip() == '':
        await _send_error(client, ID_SIGNAL_TO_CLIENT_PUBLISH, 'missing channel_id')
        return
    channel_id = str(raw_channel_id)

    client['role'] = 'publisher'
    client['channel_id'] = channel_id
    client['stream_id'] = f"stream_{channel_id}"

    if channel_id not in channels:
        channels[channel_id] = {'publisher': client['id'], 'subscriber': None}
    else:
        channels[channel_id]['publisher'] = client['id']
        channels[channel_id]['subscriber'] = None

    await _send(client, {
        'message_id': ID_SIGNAL_TO_CLIENT_PUBLISH,
        'code': CODE_SUCCESS,
        'stream_id': client['stream_id'],
    })
    print(
        f"[PUBLISH] {client['peer_name']} -> room={channel_id!r} "
        f"(wire_type={type(raw_channel_id).__name__})", flush=True)


async def _handle_subscribe(client: dict, msg: dict) -> None:
    raw_channel_id = msg.get('channel_id')
    if raw_channel_id is None or str(raw_channel_id).strip() == '':
        await _send_error(client, ID_SIGNAL_TO_CLIENT_SUBSCRIBE, 'missing channel_id')
        return
    channel_id = str(raw_channel_id)

    ch = channels.get(channel_id)
    if not ch or not ch.get('publisher'):
        await _send_error(
            client, ID_SIGNAL_TO_CLIENT_SUBSCRIBE,
            f"stream not available: room={channel_id!r} "
            f"wire_type={type(raw_channel_id).__name__} "
            f"published_rooms={list(channels.keys())}")
        return

    old_id = ch.get('subscriber')
    if old_id and old_id != client['id']:
        old = clients.get(old_id)
        ch['subscriber'] = None
        if old and old.get('ws') is not None:
            print(f"[TAKEOVER] replacing stale subscriber on room {channel_id}", flush=True)
            try:
                await old['ws'].close(code=4000, reason='new subscriber takeover')
            except Exception as exc:
                print(f"[TAKEOVER] close failed: {exc}", flush=True)

    client['role'] = 'subscriber'
    client['channel_id'] = channel_id
    client['stream_id'] = f"stream_{channel_id}"
    ch['subscriber'] = client['id']

    await _send(client, {
        'message_id': ID_SIGNAL_TO_CLIENT_SUBSCRIBE,
        'code': CODE_READY,
        'stream_id': client['stream_id'],
    })

    pub_client = clients.get(ch['publisher'])
    if pub_client:
        await _send(pub_client, {
            'message_id': ID_SIGNAL_TO_CLIENT_PUBLISH,
            'code': CODE_READY,
            'stream_id': pub_client['stream_id'],
        })
        print(f"[SUBSCRIBE] {client['peer_name']} -> room {channel_id}; publisher READY sent", flush=True)


async def _handle_message(client: dict, msg: dict) -> None:
    ch = channels.get(client.get('channel_id'))
    if not ch:
        return

    role = client.get('role')
    if role == 'publisher':
        target_id = ch.get('subscriber')
    elif role == 'subscriber':
        target_id = ch.get('publisher')
    else:
        return

    if target_id:
        target = clients.get(target_id)
        if target:
            forward = dict(msg)
            forward['message_id'] = ID_SIGNAL_TO_CLIENT_MESSAGE
            await _send(target, forward)
            msg_type = msg.get('type')
            if msg_type == 0:
                sdp = msg.get('body') if isinstance(msg.get('body'), str) else ''
                profile = re.search(r'profile-level-id=([0-9A-Fa-f]+)', sdp)
                video = next((x.strip() for x in sdp.splitlines() if x.startswith('m=video')), 'm=video?')
                if DEBUG_SIGNAL:
                    print(
                        f"[DEBUG][SDP] room={client.get('channel_id')} {role}->{target.get('role')} "
                        f"{'offer' if role == 'publisher' else 'answer'} "
                        f"profile={profile.group(1) if profile else '?'} {video}", flush=True)
            elif msg_type == 1:
                body = msg.get('body') if isinstance(msg.get('body'), dict) else {}
                candidate = str(body.get('candidate') or '').strip()
                if not candidate:
                    return
                if DEBUG_SIGNAL:
                    print(
                        f"[DEBUG][ICE] room={client.get('channel_id')} {role}->{target.get('role')} "
                        f"mid={body.get('mid')} index={body.get('mLineIndex')} {candidate}", flush=True)


async def _handle_disconnect(client_id: str) -> None:
    client = clients.pop(client_id, None)
    if client is None:
        return

    print(f"[-] Client disconnected: {client.get('peer_name') or client_id}", flush=True)

    channel_id = client.get('channel_id')
    if channel_id:
        ch = channels.get(channel_id)
        if ch:
            if client.get('role') == 'publisher' and ch.get('publisher') == client_id:
                channels.pop(channel_id, None)
                print(f"[CLEAN] Channel {channel_id} removed", flush=True)
            elif client.get('role') == 'subscriber' and ch.get('subscriber') == client_id:
                pub_id = ch.get('publisher')
                ch['subscriber'] = None
                print(f"[UNSUB] Subscriber left {channel_id}", flush=True)
                if pub_id:
                    pub_client = clients.get(pub_id)
                    if pub_client:
                        await _send(pub_client, {
                            'message_id': ID_SIGNAL_TO_CLIENT_SUBSCRIBER_DISCONNECTED,
                            'code': CODE_SUCCESS,
                            'stream_id': pub_client.get('stream_id'),
                        })
                        print(
                            f"[NOTIFY] Publisher {pub_client.get('peer_name')} "
                            f"notified about subscriber disconnect",
                            flush=True,
                        )


async def _connection_handler(ws, path=None) -> None:
    client_id = _generate_id()
    client = {
        'id': client_id,
        'ws': ws,
        'peer_name': None,
        'role': None,
        'channel_id': None,
        'stream_id': None,
    }
    clients[client_id] = client
    print(f"[+] Client connected: {client_id}", flush=True)

    try:
        async for data in ws:
            try:
                msg = json.loads(data)
            except json.JSONDecodeError:
                print(f'Invalid JSON: {data}', file=sys.stderr, flush=True)
                continue

            if client_id not in clients:
                break

            msg_id = msg.get('message_id')
            if msg_id == ID_CLIENT_TO_SIGNAL_LOGIN:
                await _handle_login(client, msg)
            elif msg_id == ID_CLIENT_TO_SIGNAL_PUBLISH:
                await _handle_publish(client, msg)
            elif msg_id == ID_CLIENT_TO_SIGNAL_SUBSCRIBE:
                await _handle_subscribe(client, msg)
            elif msg_id == ID_CLIENT_TO_SIGNAL_MESSAGE:
                await _handle_message(client, msg)
            else:
                print(f'Unknown message_id: {msg_id}', flush=True)
    except websockets.exceptions.ConnectionClosed:
        pass
    finally:
        await _handle_disconnect(client_id)


async def _main(node: Node, host: str, port: int) -> None:
    node.get_logger().info(f"Signal server (WS) running on ws://{host}:{port}")
    node.get_logger().info("One Publisher <-> One Subscriber per channel")
    async with websockets.serve(_connection_handler, host, port):
        while rclpy.ok():
            rclpy.spin_once(node, timeout_sec=0.0)
            await asyncio.sleep(0.1)


def main(args=None) -> None:
    rclpy.init(args=args)
    node = Node('webrtc_signal_server')
    node.declare_parameter('host', '0.0.0.0')
    node.declare_parameter('port', 8554)

    host = node.get_parameter('host').get_parameter_value().string_value
    port = node.get_parameter('port').get_parameter_value().integer_value

    try:
        asyncio.run(_main(node, host, port))
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == '__main__':
    main()
