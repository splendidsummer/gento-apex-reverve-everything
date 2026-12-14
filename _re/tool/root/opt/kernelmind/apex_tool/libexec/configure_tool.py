#!/usr/bin/python3
"""Local CLI for the same independent Tool configuration used by the frontend."""
import argparse
from tool_config_provider import ToolConfig, ToolError, drop_data_identity
from tool_config_contract import TYPES


def configure(interactive=False, kind=None, transport=None):
    manager = ToolConfig()
    snapshot = manager.execute('read', {})
    config = snapshot['config']
    if interactive:
        # Terminals cannot seek; use separate read and write streams.
        with open('/dev/tty', 'r') as tty_in, open('/dev/tty', 'w') as tty_out:
            tty_out.write('\nTool type: '+', '.join(TYPES)+'\n')
            tty_out.write(f"Selection [{config['tool_type']}]: ")
            tty_out.flush()
            kind = tty_in.readline().strip() or kind or config['tool_type']
            tty_out.write(f"Transport bridge/direct [{config['transport']}]: ")
            tty_out.flush()
            transport = tty_in.readline().strip() or transport or config['transport']
    patch = {key: value for key, value in {'tool_type': kind, 'transport': transport}.items() if value is not None}
    if not patch:
        print(f"Tool configuration preserved: {config['tool_type']}/{config['transport']}")
        return
    # Installation never restarts a running actuator. Use the UI/CLI apply after
    # stopping Teleop for configuration changes during normal operation.
    if manager.running():
        raise ToolError(423, 'tool_active', 'Stop Tool before changing installer selections')
    saved = manager.execute('patch', {'base_revision': snapshot['revision'], 'schema_version': 1, 'patch': patch})
    manager.execute('apply', {'revision': saved['revision'], 'confirm': True})
    print('Tool configuration applied while stopped; no driver started.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--type', choices=TYPES)
    parser.add_argument('--transport', choices=['bridge', 'direct'])
    parser.add_argument('--noninteractive', action='store_true')
    args = parser.parse_args()
    drop_data_identity()
    configure(interactive=not args.noninteractive, kind=args.type, transport=args.transport)
