#!/usr/bin/env python3
import json
import shutil
import subprocess
from typing import Optional, Tuple

import rclpy
from rclpy.node import Node
from rclpy.qos import DurabilityPolicy, QoSProfile, ReliabilityPolicy
from std_msgs.msg import String


class KernelmindPackageInfoNode(Node):
    def __init__(self):
        super().__init__('kernelmind_package_info_node')

        self.package_name = self.declare_parameter('package_name', 'kernelmind-apex').value
        self.publish_topic = self.declare_parameter('publish_topic', '/info/apex_package_info').value
        self.interval_s = float(self.declare_parameter('interval_s', 10.0).value)

        qos_profile = QoSProfile(depth=1)
        qos_profile.durability = DurabilityPolicy.TRANSIENT_LOCAL
        qos_profile.reliability = ReliabilityPolicy.RELIABLE

        self.publisher = self.create_publisher(String, self.publish_topic, qos_profile)
        self.timer = self.create_timer(self.interval_s, self.publish_info)

        self.publish_info()

        self.get_logger().info(
            f'Kernelmind package info node started. package={self.package_name}, '
            f'topic={self.publish_topic}, interval_s={self.interval_s}'
        )

    def publish_info(self) -> None:
        info = {
            'package': self.package_name,
            'installed': False,
            'version': None,
            'status': None,
            'error': None,
        }

        package_info, error = self.get_package_info(self.package_name)
        if error:
            info['error'] = error
        elif package_info:
            info['installed'] = True
            info['version'] = package_info[0]
            info['status'] = package_info[1]

        msg = String()
        msg.data = json.dumps(info, ensure_ascii=True)
        self.publisher.publish(msg)

    def get_package_info(self, package_name: str) -> Tuple[Optional[Tuple[str, str]], Optional[str]]:
        if not shutil.which('dpkg-query'):
            return None, 'dpkg-query not found'

        try:
            result = subprocess.run(
                [
                    'dpkg-query',
                    '-W',
                    '-f=${Version}\t${Status}\n',
                    package_name,
                ],
                check=False,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                text=True,
            )
        except OSError as exc:
            return None, f'Failed to run dpkg-query: {exc}'

        if result.returncode != 0:
            stderr = (result.stderr or '').strip()
            if stderr:
                return None, stderr
            return None, f'Package {package_name} not found'

        output = (result.stdout or '').strip()
        if not output:
            return None, f'Package {package_name} not found'

        parts = output.split('\t', 1)
        if len(parts) == 1:
            return None, f'Unexpected dpkg-query output: {output}'

        version, status = parts[0].strip(), parts[1].strip()
        return (version, status), None


def main(args=None):
    rclpy.init(args=args)
    node = KernelmindPackageInfoNode()

    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
