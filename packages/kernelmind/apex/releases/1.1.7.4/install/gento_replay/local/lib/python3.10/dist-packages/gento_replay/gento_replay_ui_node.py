#!/usr/bin/env python3

from __future__ import annotations

import json
import os
import shutil
import threading
import time
from pathlib import Path
from typing import Any, Dict, List, Optional

import rclpy
import uvicorn
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from marvin_msgs.srv import GentoReplay as GentoReplaySrv
from pydantic import BaseModel
from rclpy.executors import ExternalShutdownException
from rclpy.node import Node
from std_msgs.msg import String


app = FastAPI(title='Gento Replay UI')
app.add_middleware(
    CORSMiddleware,
    allow_origins=['*'],
    allow_credentials=True,
    allow_methods=['*'],
    allow_headers=['*'],
)

ui_node: Optional['GentoReplayUiNode'] = None


class ReplayCommand(BaseModel):
    data: Optional[int] = None
    command: Optional[str] = None
    name: str = ''


@app.get('/api/gento_replay/status')
def get_gento_replay_status() -> Dict[str, Any]:
    if ui_node is None:
        return {'success': False, 'message': 'gento_replay_ui_node is not initialized'}
    return ui_node.get_status()


@app.get('/api/gento_replay/bags')
def get_gento_replay_bags() -> List[Dict[str, Any]]:
    if ui_node is None:
        return []
    return ui_node.get_bags()


@app.delete('/api/gento_replay/bags/latest')
def delete_latest_gento_replay_bag() -> Dict[str, Any]:
    if ui_node is None:
        return {'success': False, 'message': 'gento_replay_ui_node is not initialized'}
    return ui_node.delete_latest_bag()


@app.post('/api/gento_replay/record')
def control_gento_replay_record(command: ReplayCommand) -> Dict[str, Any]:
    if ui_node is None:
        return {'success': False, 'message': 'gento_replay_ui_node is not initialized'}
    return ui_node.call_record(command)


@app.post('/api/gento_replay/playback')
def control_gento_replay_playback(command: ReplayCommand) -> Dict[str, Any]:
    if ui_node is None:
        return {'success': False, 'message': 'gento_replay_ui_node is not initialized'}
    return ui_node.call_playback(command)


class GentoReplayUiNode(Node):
    def __init__(self) -> None:
        super().__init__('gento_replay_ui_node')

        self.record_service_name = str(
            self.declare_parameter(
                'record_service',
                'control/gento_replay/record_named',
            ).value
        )
        self.playback_service_name = str(
            self.declare_parameter(
                'playback_service',
                'control/gento_replay/playback_named',
            ).value
        )
        self.status_topic = str(
            self.declare_parameter('status_topic', 'info/gento_replay/status').value
        )
        self.record_dir = str(
            self.declare_parameter(
                'record_dir',
                os.path.expanduser('~/gento_replay_bags'),
            ).value
        )
        self.service_timeout = float(self.declare_parameter('service_timeout', 3.0).value)
        self.ui_host = str(self.declare_parameter('ui_host', '0.0.0.0').value)
        self.ui_port = int(self.declare_parameter('ui_port', 8012).value)

        self.record_client = self.create_client(GentoReplaySrv, self.record_service_name)
        self.playback_client = self.create_client(GentoReplaySrv, self.playback_service_name)
        self.status_sub = self.create_subscription(
            String,
            self.status_topic,
            self.status_callback,
            10,
        )

        self.status_lock = threading.Lock()
        self.latest_status: Dict[str, Any] = {
            'recording': False,
            'playback_active': False,
            'record_dir': self.record_dir,
            'last_message': 'waiting for gento_replay status',
        }
        self.last_status_time = 0.0

        self.get_logger().info(
            f'gento_replay UI ready on {self.ui_host}:{self.ui_port}; '
            f'record_service={self.record_service_name}, '
            f'playback_service={self.playback_service_name}'
        )

    def status_callback(self, msg: String) -> None:
        try:
            status = json.loads(msg.data)
        except json.JSONDecodeError:
            self.get_logger().warn(f'Invalid gento replay status JSON: {msg.data}')
            return

        with self.status_lock:
            self.latest_status = status
            self.last_status_time = time.time()
            self.record_dir = str(status.get('record_dir') or self.record_dir)

    def get_status(self) -> Dict[str, Any]:
        with self.status_lock:
            status = dict(self.latest_status)
            last_status_time = self.last_status_time

        status['success'] = True
        status['status_age_sec'] = time.time() - last_status_time if last_status_time else None
        status['record_service_available'] = self.record_client.service_is_ready()
        status['playback_service_available'] = self.playback_client.service_is_ready()
        return status

    def get_bags(self) -> List[Dict[str, Any]]:
        bags: List[Dict[str, Any]] = []
        root = Path(self.record_dir).expanduser()
        if not root.exists():
            return bags

        for item in root.iterdir():
            if not item.is_dir():
                continue
            if not (item / 'metadata.yaml').exists() and not list(item.glob('*.mcap')):
                continue
            try:
                bag_files = list(item.rglob('*.mcap')) or list(item.rglob('*.db3'))
                bags.append({
                    'name': item.name,
                    'path': str(item),
                    'size': sum(path.stat().st_size for path in bag_files),
                    'modified_time': item.stat().st_mtime,
                })
            except OSError as exc:
                self.get_logger().warn(f'Failed to read replay bag {item}: {exc}')

        bags.sort(key=lambda bag: bag.get('modified_time', 0.0), reverse=True)
        return bags

    def delete_latest_bag(self) -> Dict[str, Any]:
        with self.status_lock:
            recording = bool(self.latest_status.get('recording', False))
            playback_active = bool(self.latest_status.get('playback_active', False))

        if recording:
            return {
                'success': False,
                'message': 'Cannot delete a recording while recording is active.',
            }
        if playback_active:
            return {
                'success': False,
                'message': 'Cannot delete a recording while playback is active.',
            }

        bags = self.get_bags()
        if not bags:
            return {'success': False, 'message': 'No recording bag found.'}

        root = Path(self.record_dir).expanduser()
        latest = bags[0]
        bag_name = str(latest.get('name', ''))
        bag_path = root / bag_name
        try:
            root_resolved = root.resolve(strict=True)
            if bag_path.is_symlink():
                return {'success': False, 'message': 'Latest recording path is invalid.'}
            bag_resolved = bag_path.resolve(strict=True)
            if bag_resolved.parent != root_resolved:
                return {'success': False, 'message': 'Latest recording path is invalid.'}
            shutil.rmtree(bag_resolved)
        except FileNotFoundError:
            return {
                'success': False,
                'message': 'Latest recording disappeared before it could be deleted.',
            }
        except OSError as exc:
            self.get_logger().error(f'Failed to delete latest replay bag {bag_path}: {exc}')
            return {'success': False, 'message': f'Failed to delete latest recording: {exc}'}

        return {
            'success': True,
            'message': f'Deleted latest recording: {bag_name}',
            'deleted': latest,
        }

    def call_record(self, command: ReplayCommand) -> Dict[str, Any]:
        return self.call_gento_replay_service(
            self.record_client,
            self.record_service_name,
            command,
        )

    def call_playback(self, command: ReplayCommand) -> Dict[str, Any]:
        return self.call_gento_replay_service(
            self.playback_client,
            self.playback_service_name,
            command,
        )

    def call_gento_replay_service(
        self,
        client,
        service_name: str,
        command: ReplayCommand,
    ) -> Dict[str, Any]:
        data = self.command_to_data(command)
        if data is None:
            return {
                'success': False,
                'message': 'Invalid command. Use data=1/start or data=0/stop.',
            }

        if not client.wait_for_service(timeout_sec=1.0):
            return {
                'success': False,
                'message': f'Service unavailable: {service_name}',
            }

        request = GentoReplaySrv.Request()
        request.data = data
        request.name = command.name
        future = client.call_async(request)

        deadline = time.time() + self.service_timeout
        while rclpy.ok() and not future.done() and time.time() < deadline:
            time.sleep(0.01)

        if not future.done():
            return {
                'success': False,
                'message': f'Service call timed out: {service_name}',
            }

        response = future.result()
        return {
            'success': bool(response.success),
            'error_code': int(response.error_code),
            'message': response.message,
        }

    @staticmethod
    def command_to_data(command: ReplayCommand) -> Optional[int]:
        if command.data is not None:
            return int(command.data)

        if command.command is None:
            return None

        normalized = command.command.strip().lower()
        if normalized in ('start', 'play', 'record', 'on'):
            return 1
        if normalized in ('stop', 'off'):
            return 0
        return None

    def run_api(self) -> None:
        uvicorn.run(
            app,
            host=self.ui_host,
            port=self.ui_port,
            access_log=False,
            log_level='info',
        )


def main(args: Optional[List[str]] = None) -> None:
    global ui_node
    rclpy.init(args=args)
    ui_node = GentoReplayUiNode()
    api_thread = threading.Thread(target=ui_node.run_api, daemon=True)
    api_thread.start()
    try:
        rclpy.spin(ui_node)
    except (KeyboardInterrupt, ExternalShutdownException):
        pass
    finally:
        if ui_node is not None:
            ui_node.destroy_node()
        if rclpy.ok():
            rclpy.shutdown()


if __name__ == '__main__':
    main()
