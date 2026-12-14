import socket
import json
import threading
import time
import logging
import math

# Configure logging to strictly match the original ROS2 get_logger().info() style
logging.basicConfig(level=logging.INFO, format='[%(levelname)s] %(message)s')

class MockLogger:
    def info(self, msg): logging.info(msg)
    def warn(self, msg): logging.warning(msg)
    def error(self, msg): logging.error(msg)
    def debug(self, msg): logging.debug(msg)

class PoseGripMsg:
    def __init__(self, px=0.0, py=0.0, pz=0.0, qx=0.0, qy=0.0, qz=0.0, qw=1.0, vibration=0.0):
        self.px, self.py, self.pz = px, py, pz
        self.qx, self.qy, self.qz, self.qw = qx, qy, qz, qw
        self.vibration = vibration

    def pack(self):
        data = {
            "px": self.px, "py": self.py, "pz": self.pz,
            "qx": self.qx, "qy": self.qy, "qz": self.qz, "qw": self.qw,
            "vibration": self.vibration,
        }
        return json.dumps(data).encode('utf-8')

class MockUDPPoseReceiver:
    def __init__(self):
        self.logger = MockLogger()
        
        # Unity Default Ports (Matches C# EXACTLY to avoid code changes)
        self.tcp_port = 9010
        self.udp_portA = 29000  # Left Hand Receive
        self.udp_portB = 29001  # Right Hand Receive
        self.udp_fb_A = 29002   # Left Hand Feedback (to Unity)
        self.udp_fb_B = 29003   # Right Hand Feedback (to Unity)
        self.udp_portC = 29004  # Body Receive
        
        self.discovery_port = 8888
        self.udp_ip = '0.0.0.0'
        self.vr_ip = '127.0.0.1' # Will auto-update upon TCP connection or Discovery

        # Broadcaster settings matching original
        self.broadcast_name = 'ApexHost'
        self.broadcast_model = 'Windows_Mock'
        self.broadcast_app_version = '251223'

        # Sockets Setup
        self._setup_sockets()

        # Threading Events
        self._tcp_connected = threading.Event()
        self._tcp_thread = threading.Thread(
            target=self._tcp_session_manager,
            args=(self.tcp_port, 5.0), # 5.0s heartbeat timeout matching Unity
            daemon=True,
            name='tcp_session_manager',
        )
        self._tcp_thread.start()
        self.get_logger().info(f'TCP session manager listening on port {self.tcp_port}')
        self.get_logger().info(f'Listening UDP on {self.udp_ip}:{self.udp_portA}, {self.udp_ip}:{self.udp_portB}')

        # Start background threads for listening and mocking
        threading.Thread(target=self._udp_listen_loop, daemon=True).start()
        threading.Thread(target=self._discovery_loop, daemon=True).start()
        threading.Thread(target=self._mock_ros_feedback_loop, daemon=True).start()

    def get_logger(self):
        return self.logger

    def _setup_sockets(self):
        # Incoming UDP from Unity
        self.socka = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.socka.bind((self.udp_ip, self.udp_portA))
        self.socka.setblocking(False)

        self.sockb = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sockb.bind((self.udp_ip, self.udp_portB))
        self.sockb.setblocking(False)

        self.sockc = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sockc.bind((self.udp_ip, self.udp_portC))
        self.sockc.setblocking(False)

        # Discovery and Broadcast
        self.sock_discovery = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sock_discovery.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        self.sock_discovery.bind((self.udp_ip, self.discovery_port))
        self.sock_discovery.setblocking(False)

        self.sock_bcast = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sock_bcast.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)

        # Outgoing Feedback to Unity
        self.sock_fb_A = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self.sock_fb_B = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)

    def _tcp_session_manager(self, port: int, heartbeat_timeout: float):
        """Identical logic to the original TCP Session Manager."""
        server_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        server_sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        server_sock.bind(('0.0.0.0', port))
        server_sock.listen(1)

        while True:
            conn = None
            try:
                self.get_logger().info(f'[TCP] Waiting for headset on port {port}...')
                conn, addr = server_sock.accept()
                conn.settimeout(heartbeat_timeout)

                self._tcp_connected.set()
                self.get_logger().info(f'[TCP] Headset connected from {addr[0]}:{addr[1]}')

                if addr[0] != self.vr_ip:
                    self.get_logger().info(f'[TCP] Updated vr_ip: {self.vr_ip} -> {addr[0]}')
                    self.vr_ip = addr[0]

                while True:
                    try:
                        data = conn.recv(256)
                        if not data:
                            raise ConnectionResetError('remote closed connection')
                        
                        text = data.decode('utf-8', errors='ignore')
                        if 'PING' in text:
                            conn.sendall(b'PING')
                            continue

                        conn.sendall(data)
                    except socket.timeout:
                        self.get_logger().warn(
                            f'[TCP] Heartbeat timeout ({heartbeat_timeout:.1f}s) - '
                            f'headset {addr[0]} considered disconnected'
                        )
                        break
                    except (ConnectionResetError, OSError) as e:
                        self.get_logger().warn(f'[TCP] Connection lost: {e}')
                        break

            except Exception as e:
                self.get_logger().error(f'[TCP] Session manager error: {e}')

            finally:
                if conn is not None:
                    try: conn.close()
                    except: pass
                self._tcp_connected.clear()
                self.get_logger().warn('[TCP] Headset disconnected')

    def listen_udp_A(self):
        try:
            data, _ = self.socka.recvfrom(1024)
            pose_data = json.loads(data.decode('utf-8'))
            # Mocking the ROS logic: just verify we can parse it
            buttonX = pose_data.get('buttonX', False)
            if buttonX:
                self.get_logger().info("Button X pressed (Mock toggle recording)")
        except BlockingIOError: pass

    def listen_udp_B(self):
        try:
            data, _ = self.sockb.recvfrom(1024)
            json.loads(data.decode('utf-8'))
        except BlockingIOError: pass

    def listen_udp_C(self):
        try:
            data, _ = self.sockc.recvfrom(2048)
            json.loads(data.decode('utf-8'))
        except BlockingIOError: pass

    def listen_discovery(self):
        try:
            data, addr = self.sock_discovery.recvfrom(4096)
            text = data.decode('utf-8', errors='replace')
            obj = json.loads(text)

            if obj.get('name') == 'ApexHeadset':
                new_ip = addr[0]
                if new_ip != self.vr_ip:
                    old = self.vr_ip
                    self.vr_ip = new_ip
                    self.get_logger().info(
                        f"Updated vr_ip from {old} to {self.vr_ip} (discovered from {addr[0]}:{addr[1]}) - payload name=ApexHeadset"
                    )
        except BlockingIOError: pass
        except json.JSONDecodeError: pass

    def send_broadcast(self):
        payload = {
            'name': self.broadcast_name,
            'model': self.broadcast_model,
            'app_version': self.broadcast_app_version,
        }
        try:
            text = json.dumps(payload)
            self.sock_bcast.sendto(text.encode('utf-8'), ('<broadcast>', self.discovery_port))
        except Exception as e:
            pass # Broadcasting is best-effort

    def _udp_listen_loop(self):
        """Timer equivalent loop for fast UDP polling"""
        while True:
            self.listen_udp_A()
            self.listen_udp_B()
            self.listen_udp_C()
            time.sleep(0.01)

    def _discovery_loop(self):
        """Timer equivalent loop for discovery and broadcasting"""
        while True:
            self.listen_discovery()
            self.send_broadcast()
            time.sleep(1.0)

    def _mock_ros_feedback_loop(self):
        """
        Simulates tcp_callback_A and tcp_callback_B.
        Instead of waiting for ROS TF trees, we generate a gentle floating motion
        to prove to the Unity client that feedback data is successfully arriving.
        """
        start_time = time.time()
        while True:
            if self._tcp_connected.is_set():
                t = time.time() - start_time
                # Generate a mock pose (gentle sine wave floating)
                mock_pos_L = PoseGripMsg(px=0.2 + math.sin(t)*0.1, py=1.0, pz=0.5)
                mock_pos_R = PoseGripMsg(px=-0.2 + math.cos(t)*0.1, py=1.0, pz=0.5)

                try:
                    self.sock_fb_A.sendto(mock_pos_L.pack(), (self.vr_ip, self.udp_fb_A))
                    self.sock_fb_B.sendto(mock_pos_R.pack(), (self.vr_ip, self.udp_fb_B))
                except Exception as e:
                    self.get_logger().warn(f"Mock feedback send failed: {e}")
            
            time.sleep(0.05) # 20Hz update rate

if __name__ == '__main__':
    backend = MockUDPPoseReceiver()
    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        print("\nShutting down Mock Backend.")
