#!/usr/bin/env python3
"""
ROS 2 image viewer.
Subscribes to sensor_msgs/Image (including NV12) or
sensor_msgs/CompressedImage (JPEG/PNG) and displays it with OpenCV.

Usage:
    ros2 run gmsl_quadcam compressed_viewer.py
    ros2 run gmsl_quadcam compressed_viewer.py --ros-args -p topic:=/my/topic
    python3 compressed_viewer.py                     # run directly
"""

import sys

import numpy as np
import cv2
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, QoSReliabilityPolicy, QoSHistoryPolicy
from sensor_msgs.msg import CompressedImage, Image


class CompressedViewer(Node):
    def __init__(self):
        super().__init__("compressed_viewer")

        self.declare_parameter(
            "topic", "/camera/left_eye/image_raw/compressed"
        )
        self.declare_parameter("window_title", "Compressed Image Viewer")
        self.declare_parameter("scale", 1.0)
        self.declare_parameter("input_type", "auto")

        topic = self.get_parameter("topic").value
        self.title = self.get_parameter("window_title").value
        self.scale = self.get_parameter("scale").value
        input_type = self.get_parameter("input_type").value.lower()

        if self.scale <= 0.0:
            raise ValueError("'scale' must be greater than zero")
        if input_type not in ("auto", "image", "compressed"):
            raise ValueError(
                "'input_type' must be one of: auto, image, compressed"
            )

        qos = QoSProfile(
            reliability=QoSReliabilityPolicy.BEST_EFFORT,
            history=QoSHistoryPolicy.KEEP_LAST,
            depth=1,
        )

        # In auto mode both subscriptions use the same topic name. DDS only
        # connects the subscription whose message type matches the publisher.
        self._viewer_subscriptions = []
        if input_type in ("auto", "image"):
            self._viewer_subscriptions.append(
                self.create_subscription(Image, topic, self._image_callback, qos)
            )
        if input_type in ("auto", "compressed"):
            self._viewer_subscriptions.append(
                self.create_subscription(
                    CompressedImage, topic, self._compressed_callback, qos
                )
            )

        self._logged_first_frame = False
        self._warned_compressed_decode = False
        self.get_logger().info(
            f"Subscribing to '{topic}' (input_type={input_type})"
        )

        cv2.namedWindow(self.title, cv2.WINDOW_NORMAL)

    def _image_callback(self, msg: Image):
        encoding = msg.encoding.lower()
        buf = np.frombuffer(msg.data, dtype=np.uint8)
        width = int(msg.width)
        height = int(msg.height)
        step = int(msg.step)

        try:
            if encoding == "nv12":
                if width % 2 or height % 2:
                    raise ValueError("NV12 width and height must be even")
                if step == 0:
                    step = width
                if step < width:
                    raise ValueError(f"step={step} is smaller than width={width}")

                rows = height * 3 // 2
                required = rows * step
                if buf.size < required:
                    raise ValueError(
                        f"buffer has {buf.size} bytes, expected at least {required}"
                    )

                # Keep the Y and interleaved UV planes together, removing any
                # row padding before asking OpenCV to convert NV12 to BGR.
                nv12 = buf[:required].reshape(rows, step)[:, :width]
                frame = cv2.cvtColor(
                    np.ascontiguousarray(nv12), cv2.COLOR_YUV2BGR_NV12
                )
            elif encoding in ("bgr8", "rgb8"):
                if step == 0:
                    step = width * 3
                required = height * step
                if step < width * 3 or buf.size < required:
                    raise ValueError("invalid RGB/BGR image buffer")
                frame = buf[:required].reshape(height, step)[:, : width * 3]
                frame = np.ascontiguousarray(frame.reshape(height, width, 3))
                if encoding == "rgb8":
                    frame = cv2.cvtColor(frame, cv2.COLOR_RGB2BGR)
            elif encoding in ("mono8", "8uc1"):
                if step == 0:
                    step = width
                required = height * step
                if step < width or buf.size < required:
                    raise ValueError("invalid mono image buffer")
                frame = np.ascontiguousarray(
                    buf[:required].reshape(height, step)[:, :width]
                )
            else:
                self.get_logger().warn(
                    f"Unsupported raw image encoding '{msg.encoding}'",
                    throttle_duration_sec=5.0,
                )
                return
        except (ValueError, cv2.error) as exc:
            self.get_logger().warn(
                f"Failed to decode {encoding} image: {exc}",
                throttle_duration_sec=5.0,
            )
            return

        self._show(frame, f"{encoding} {width}x{height}")

    def _compressed_callback(self, msg: CompressedImage):
        buf = np.frombuffer(msg.data, dtype=np.uint8)
        frame = cv2.imdecode(buf, cv2.IMREAD_COLOR)

        if frame is None:
            if not self._warned_compressed_decode:
                self._warned_compressed_decode = True
                self.get_logger().warn(
                    "Failed to decode compressed image. OpenCV imdecode supports "
                    "JPEG/PNG data, but not an H.264 byte stream "
                    f"(format='{msg.format}')."
                )
            return

        self._show(frame, msg.format or "compressed")

    def _show(self, frame, description):
        if not self._logged_first_frame:
            self._logged_first_frame = True
            self.get_logger().info(f"Displaying first frame ({description})")

        if self.scale != 1.0:
            h, w = frame.shape[:2]
            scaled_w = max(1, int(w * self.scale))
            scaled_h = max(1, int(h * self.scale))
            frame = cv2.resize(frame, (scaled_w, scaled_h))

        cv2.imshow(self.title, frame)
        key = cv2.waitKey(1)
        if key == ord("q") or key == 27:  # q or Esc
            self.get_logger().info("Quit key pressed, shutting down")
            if rclpy.ok():
                rclpy.shutdown()


def main():
    rclpy.init(args=sys.argv)
    node = CompressedViewer()
    try:
        rclpy.spin(node)
    except KeyboardInterrupt:
        pass
    finally:
        cv2.destroyAllWindows()
        node.destroy_node()


if __name__ == "__main__":
    main()
