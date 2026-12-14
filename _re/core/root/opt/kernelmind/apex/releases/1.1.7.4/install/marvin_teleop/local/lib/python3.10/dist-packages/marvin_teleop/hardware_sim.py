#!/usr/bin/env python3

import rclpy
from rclpy.node import Node
from marvin_msgs.msg import Jointfeedback
from sensor_msgs.msg import JointState
from std_msgs.msg import Header

# Joint names in order, matching Jointfeedback's arm_positions layout.
ARM_JOINT_NAMES = [
    'Joint1_L', 'Joint2_L', 'Joint3_L', 'Joint4_L', 'Joint5_L', 'Joint6_L', 'Joint7_L',
    'Joint1_R', 'Joint2_R', 'Joint3_R', 'Joint4_R', 'Joint5_R', 'Joint6_R', 'Joint7_R',
]

# Default resting pose from config/marvin_robot.srdf, order L1..L7,R1..R7 (radians).
DEFAULT_ARM_POSITIONS = [
    1.57, -1.57, -1.57, -1.57, 0.0, 0.0, 0.0,
    -1.57, -1.57, 1.57, -1.57, 0.0, 0.0, 0.0,
]


class HardwareSimulator(Node):
    """
    Hardware simulator node that publishes joint feedback with a fixed resting pose,
    standing in for a real robot's joint feedback stream during teleop testing.
    """

    def __init__(self):
        super().__init__('hardware_simulator')

        self.declare_parameter('arm_positions', DEFAULT_ARM_POSITIONS)
        self.declare_parameter('publish_rate_hz', 100.0)

        self.arm_positions = [
            float(v) for v in self.get_parameter('arm_positions').value
        ]
        if len(self.arm_positions) != 14:
            self.get_logger().warn(
                f'arm_positions has {len(self.arm_positions)} values, expected 14; '
                'padding/truncating to 14.'
            )
            self.arm_positions = (self.arm_positions + [0.0] * 14)[:14]
        self.arm_velocities = [0.0] * 14
        self.arm_efforts = [0.0] * 14
        self.body_positions = [0.0] * 6
        self.body_velocities = [0.0] * 6
        self.body_efforts = [0.0] * 6
        self.head_positions = [0.0] * 3
        self.head_velocities = [0.0] * 3
        self.head_efforts = [0.0] * 3

        self.joint_feedback_pub = self.create_publisher(
            Jointfeedback, 'info/joint_feedback', 10)
        self.joint_state_pub = self.create_publisher(
            JointState, 'joint_states', 10)

        publish_rate_hz = max(1.0, float(self.get_parameter('publish_rate_hz').value))
        self.timer = self.create_timer(1.0 / publish_rate_hz, self.publish_feedback)

        self.get_logger().info(
            f'Hardware Simulator Node initialized, publishing at {publish_rate_hz:.1f} Hz '
            'to info/joint_feedback and joint_states'
        )

    def publish_feedback(self):
        """Publish joint feedback and joint state messages with the configured pose."""
        current_time = self.get_clock().now().to_msg()

        feedback_msg = Jointfeedback()
        feedback_msg.header = Header()
        feedback_msg.header.stamp = current_time
        feedback_msg.header.frame_id = 'world'
        feedback_msg.arm_positions = self.arm_positions
        feedback_msg.arm_velocities = self.arm_velocities
        feedback_msg.arm_efforts = self.arm_efforts
        feedback_msg.body_positions = self.body_positions
        feedback_msg.body_velocities = self.body_velocities
        feedback_msg.body_efforts = self.body_efforts
        feedback_msg.head_positions = self.head_positions
        feedback_msg.head_velocities = self.head_velocities
        feedback_msg.head_efforts = self.head_efforts
        self.joint_feedback_pub.publish(feedback_msg)

        joint_state_msg = JointState()
        joint_state_msg.header = Header()
        joint_state_msg.header.stamp = current_time
        joint_state_msg.name = ARM_JOINT_NAMES
        joint_state_msg.position = self.arm_positions
        joint_state_msg.velocity = self.arm_velocities
        joint_state_msg.effort = self.arm_efforts
        self.joint_state_pub.publish(joint_state_msg)


def main(args=None):
    rclpy.init(args=args)

    hardware_sim = HardwareSimulator()

    try:
        rclpy.spin(hardware_sim)
    except KeyboardInterrupt:
        pass
    finally:
        hardware_sim.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
