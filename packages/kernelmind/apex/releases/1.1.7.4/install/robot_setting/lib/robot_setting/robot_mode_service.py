#!/usr/bin/env python3
import json
import os
import rclpy
from rclpy.node import Node
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
import uvicorn
import threading
from pathlib import Path
from marvin_msgs.srv import Int
from std_srvs.srv import Trigger
from pydantic import BaseModel
from typing import Any, Dict, List, Optional
from std_msgs.msg import Int16MultiArray, String

# FastAPI应用
app = FastAPI()
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# 请求模型
class ModeRequest(BaseModel):
    mode: int  # 0, 1, 2 对应三种模式

class SpeedFactorRequest(BaseModel):
    speed_factor: float  # 速度因子：1.0, 1.2, 1.5等

class TopicSelectionModel(BaseModel):
    topics: Optional[List[str]] = None

class PlaybackControlRequest(BaseModel):
    type: str
    bag_path: Optional[str] = None
    timestamp: Optional[float] = None
    rate: Optional[float] = None

# 全局节点引用
mode_node = None

@app.post("/set_mode")
def set_robot_mode(request: ModeRequest):
    if mode_node is None:
        return {"status": "error", "message": "节点未初始化"}
    
    try:
        result = mode_node.set_mode(request.mode)
        return {"status": "success", "result": result}
    except Exception as e:
        return {"status": "error", "message": str(e)}

@app.get("/get_current_mode")
def get_current_mode():
    if mode_node is None:
        return {"status": "error", "message": "节点未初始化"}
    
    return {
        "status": "success", 
        "mode": mode_node.current_mode
    }

@app.get("/get_robot_status")
def get_robot_status():
    if mode_node is None:
        return {"status": "error", "message": "节点未初始化"}
    
    return {
        "status": "success", 
        "robot_started": mode_node.robot_started,
        "robot_error": mode_node.robot_error,
        "last_error_time": mode_node.last_error_time,
        "error_message": mode_node.error_message
    }

@app.post("/set_ready")
def start_robot():
    if mode_node is None:
        return {"status": "error", "message": "节点未初始化"}
    
    try:
        result = mode_node.start_robot()
        return {"status": "success", "result": result}
    except Exception as e:
        return {"status": "error", "message": str(e)}

@app.post("/set_vel_ratio")
def set_vel_ratio(request: SpeedFactorRequest):
    if mode_node is None:
        return {"status": "error", "message": "节点未初始化"}
    
    try:
        result = mode_node.set_vel_ratio(request.speed_factor)
        return {"status": "success", "result": result}
    except Exception as e:
        return {"status": "error", "message": str(e)}

@app.get("/get_speed_factor")
def get_speed_factor():
    if mode_node is None:
        return {"status": "error", "message": "节点未初始化"}
    
    return {
        "status": "success", 
        "speed_factor": mode_node.current_speed_factor
    }

@app.post("/api/robot/reset")
def home_arm():
    if mode_node is None:
        return {"status": "error", "message": "节点未初始化"}
    
    try:
        result = mode_node.home_arm()
        return {"status": "success", "result": result}
    except Exception as e:
        return {"status": "error", "message": str(e)}
    

@app.post("/api/gripper/restart")
def reset_grippers():
    if mode_node is None:
        return {"status": "error", "message": "节点未初始化"}
    
    try:
        result = mode_node.reset_grippers()
        return {"status": "success", "result": result}
    except Exception as e:
        return {"status": "error", "message": str(e)}

@app.get("/get_topics")
def get_topics():
    if mode_node is None:
        return {"topics": [], "error": "节点未初始化"}
    return mode_node.get_record_topics()

@app.post("/start_record")
def start_record(topic_selection: TopicSelectionModel = None):
    if mode_node is None:
        return {"status": "error", "error_message": "节点未初始化"}
    topics = topic_selection.topics if topic_selection else None
    return mode_node.start_record(topics)

@app.post("/stop_record")
def stop_record():
    if mode_node is None:
        return {"status": "error", "error_message": "节点未初始化"}
    return mode_node.stop_record()

@app.get("/record_status")
def get_record_status():
    if mode_node is None:
        return {"is_recording": False, "topics": [], "triggered_by_service": False}
    return mode_node.get_record_status()

@app.get("/storage_status")
def get_storage_status():
    if mode_node is None:
        return {"has_error": True, "error_message": "节点未初始化"}
    return mode_node.get_storage_status()

@app.post("/clear_storage_error")
def clear_storage_error():
    if mode_node is None:
        return {"status": "error", "error_message": "节点未初始化"}
    return mode_node.clear_storage_error()

@app.get("/api/bag_files")
def get_bag_files():
    if mode_node is None:
        return []
    return mode_node.get_bag_files()

@app.get("/api/bag_info")
def get_bag_info(path: str = "", fast_mode: bool = True):
    if mode_node is None:
        return {"status": "error", "message": "节点未初始化"}
    if not path:
        return {"status": "error", "message": "Missing bag path"}
    bag_info = mode_node.get_bag_info(path, fast_mode=fast_mode)
    if bag_info is None:
        return {"status": "error", "message": "Bag file not found"}
    return bag_info

@app.get("/api/playback_status")
def get_playback_status():
    if mode_node is None:
        return {}
    return mode_node.get_playback_status()

@app.post("/api/playback_control")
def playback_control(command: PlaybackControlRequest):
    if mode_node is None:
        return {"success": False, "message": "节点未初始化"}
    return {"success": mode_node.control_playback(command.dict(exclude_none=True))}
    


# ROS2节点实现
class RobotModeService(Node):
    def __init__(self):
        super().__init__('robot_mode_service')
        
        # 创建服务客户端
        self.mode_client = self.create_client(Int, '/control/set_mode')
        # 创建启动机器人服务客户端
        self.start_robot_client = self.create_client(Trigger, '/control/set_ready')
        # 创建速度控制服务客户端
        self.speed_client = self.create_client(Int, '/control/set_vel_ratio')
        self.home_arm_client = self.create_client(Trigger, '/control/home_arm')
        self.reset_grippers_client = self.create_client(Trigger, '/control/reset_grippers')
        self.recorder_command_publisher = self.create_publisher(String, '/recorder/command', 10)
        self.playback_control_publisher = self.create_publisher(String, 'control/playback_control', 10)
        # 状态变量
        self.current_mode = -1  # 未初始化状态
        self.robot_started = False  # 记录机器人启动状态
        self.current_speed_factor = 1.0  # 默认速度因子为1.0
        self.recorder_state = {
            "is_recording": False,
            "topics": [],
            "triggered_by_service": False,
            "storage": {
                "has_error": False,
                "error_message": None,
            },
        }
        self.recorder_topics = {"topics": []}
        self.playback_status = {
            'is_playing': False,
            'is_paused': False,
            'playback_rate': 1.0,
            'current_time': 0.0,
            'duration': 0.0,
            'progress': 0.0,
            'bag_path': None,
        }
        username = os.environ.get('SUDO_USER') or os.environ.get('USER') or os.environ.get('LOGNAME') or 'marvin'
        storage_root = os.environ.get('BAG_STORAGE_ROOT', os.path.join('/media', username, 'BAG_STORAGE'))
        default_bag_directory = os.path.join(storage_root, 'recorded_bags')
        self.bag_directory = str(self.declare_parameter('bag_directory', default_bag_directory).value)
        self.bag_storage_id = str(self.declare_parameter('bag_storage_id', 'mcap').value)
        self.bag_info_cache = {}
        
        # 错误状态跟踪
        self.robot_error = False  # 机器人错误状态
        self.last_error_time = None  # 最后一次错误时间
        self.error_message = ""  # 错误消息
        
        # 订阅 /info/arm_state 话题
        self.arm_state_subscriber = self.create_subscription(
            Int16MultiArray,
            '/info/arm_state',
            self.arm_state_callback,
            10
        )
        self.recorder_state_subscriber = self.create_subscription(
            String,
            '/recorder/state',
            self.recorder_state_callback,
            10
        )
        self.recorder_topics_subscriber = self.create_subscription(
            String,
            '/recorder/topics',
            self.recorder_topics_callback,
            10
        )
        self.playback_status_subscriber = self.create_subscription(
            String,
            '/playback_status',
            self.playback_status_callback,
            10
        )
        
        self.get_logger().info('机器人模式服务节点已启动')
        self.get_logger().info('订阅话题: /info/arm_state (机器人状态监听)')
        self.get_logger().info('机器人模式状态将通过话题回调自动更新')
        self.get_logger().info(f'统一HTTP API已接管录制/回放接口，bag目录: {self.bag_directory}')

    def recorder_state_callback(self, msg):
        try:
            self.recorder_state = json.loads(msg.data)
        except json.JSONDecodeError:
            self.get_logger().error(f'Invalid recorder state JSON: {msg.data}')

    def recorder_topics_callback(self, msg):
        try:
            self.recorder_topics = json.loads(msg.data)
        except json.JSONDecodeError:
            self.get_logger().error(f'Invalid recorder topics JSON: {msg.data}')

    def playback_status_callback(self, msg):
        try:
            self.playback_status = json.loads(msg.data)
        except json.JSONDecodeError:
            self.get_logger().error(f'Invalid playback status JSON: {msg.data}')

    def publish_recorder_command(self, command):
        msg = String()
        msg.data = json.dumps(command, ensure_ascii=False)
        self.recorder_command_publisher.publish(msg)

    def get_record_topics(self):
        self.publish_recorder_command({"type": "refresh"})
        return self.recorder_topics if self.recorder_topics else {"topics": []}

    def start_record(self, topics=None):
        if self.recorder_state.get("is_recording"):
            return {"status": "already recording"}
        command = {"type": "start"}
        if topics:
            command["topics"] = topics
        self.publish_recorder_command(command)
        return {"status": "started"}

    def stop_record(self):
        if not self.recorder_state.get("is_recording"):
            return {"status": "not recording"}
        self.publish_recorder_command({"type": "stop"})
        return {"status": "stopped"}

    def get_record_status(self):
        return {
            "is_recording": self.recorder_state.get("is_recording", False),
            "topics": self.recorder_state.get("topics", []),
            "triggered_by_service": self.recorder_state.get("triggered_by_service", False),
        }

    def get_storage_status(self):
        storage = self.recorder_state.get("storage", {})
        return {
            "has_error": storage.get("has_error", False),
            "error_message": storage.get("error_message"),
        }

    def clear_storage_error(self):
        self.publish_recorder_command({"type": "clear_storage_error"})
        return {"status": "cleared"}

    def get_playback_status(self):
        return self.playback_status

    def control_playback(self, command):
        try:
            msg = String()
            msg.data = json.dumps(command, ensure_ascii=False)
            self.playback_control_publisher.publish(msg)
            self.get_logger().info(f'Sent playback control command: {command}')
            return True
        except Exception as e:
            self.get_logger().error(f'Failed to send playback control command: {str(e)}')
            return False

    def get_bag_files(self) -> List[Dict[str, Any]]:
        bag_files = []
        try:
            bag_dir = Path(self.bag_directory)
            for item in bag_dir.rglob('*'):
                if item.is_dir() and (item / 'metadata.yaml').exists():
                    try:
                        stat_info = item.stat()
                        bag_data_files = list(item.glob('*.mcap')) or list(item.glob('*.db3'))
                        total_size = sum(f.stat().st_size for f in bag_data_files)
                        bag_files.append({
                            'path': str(item),
                            'name': item.name,
                            'size': total_size,
                            'modified_time': stat_info.st_mtime,
                            'created_time': stat_info.st_ctime,
                            'detailed_info_loaded': False,
                        })
                    except Exception as e:
                        self.get_logger().warning(f'Failed to read bag file information {item}: {str(e)}')
            bag_files.sort(key=lambda x: x.get('modified_time', 0), reverse=True)
        except Exception as e:
            self.get_logger().error(f'Failed to scan bag directory: {str(e)}')
        return bag_files

    def get_bag_info(self, bag_path: str, fast_mode: bool = True) -> Dict[str, Any]:
        try:
            from rosbag2_py import SequentialReader, StorageOptions, ConverterOptions
            import yaml

            if not os.path.exists(bag_path):
                return None

            cache_key = f"{bag_path}:{fast_mode}"
            current_mtime = Path(bag_path).stat().st_mtime
            if cache_key in self.bag_info_cache:
                cached_info, cached_mtime = self.bag_info_cache[cache_key]
                if cached_mtime == current_mtime:
                    return cached_info

            metadata_path = Path(bag_path) / 'metadata.yaml'
            if metadata_path.exists():
                try:
                    with open(metadata_path, 'r') as f:
                        metadata = yaml.safe_load(f)
                    if 'rosbag2_bagfile_information' in metadata:
                        bag_info = metadata['rosbag2_bagfile_information']
                        topics_info = bag_info.get('topics_with_message_count', [])
                        metadata_info = {
                            'topics': [topic['topic_metadata']['name'] for topic in topics_info],
                            'topic_count': len(topics_info),
                            'message_count': sum(topic['message_count'] for topic in topics_info),
                            'duration': bag_info.get('duration', {}).get('nanoseconds', 0) / 1e9,
                            'start_time': bag_info.get('starting_time', {}).get('nanoseconds_since_epoch', 0) / 1e9,
                        }
                        metadata_info['end_time'] = metadata_info['start_time'] + metadata_info['duration']
                        self.bag_info_cache[cache_key] = (metadata_info, current_mtime)
                        return metadata_info
                except Exception as e:
                    self.get_logger().debug(f'Failed to read metadata.yaml, using fallback method: {str(e)}')

            reader = SequentialReader()
            storage_options = StorageOptions(uri=bag_path, storage_id=self.bag_storage_id)
            converter_options = ConverterOptions(
                input_serialization_format='cdr',
                output_serialization_format='cdr'
            )
            reader.open(storage_options, converter_options)

            topics = set()
            message_count = 0
            start_time = None
            end_time = None
            max_samples = 1000 if fast_mode else None
            sample_count = 0

            while reader.has_next():
                topic, _data, timestamp = reader.read_next()
                topics.add(topic)
                message_count += 1
                sample_count += 1
                if start_time is None or timestamp < start_time:
                    start_time = timestamp
                if end_time is None or timestamp > end_time:
                    end_time = timestamp
                if max_samples and sample_count >= max_samples:
                    while reader.has_next():
                        topic, _data, timestamp = reader.read_next()
                        topics.add(topic)
                        message_count += 1
                        if end_time is None or timestamp > end_time:
                            end_time = timestamp
                    break

            duration = (end_time - start_time) / 1e9 if start_time and end_time else 0.0
            result = {
                'topics': list(topics),
                'topic_count': len(topics),
                'message_count': message_count,
                'duration': duration,
                'start_time': start_time / 1e9 if start_time else 0,
                'end_time': end_time / 1e9 if end_time else 0,
                'fast_mode_used': fast_mode,
            }
            self.bag_info_cache[cache_key] = (result, current_mtime)
            return result
        except Exception as e:
            self.get_logger().error(f'Failed to read bag file information {bag_path}: {str(e)}')
            return None
    
    def arm_state_callback(self, msg):
        """处理 /info/arm_state 话题的回调函数"""
        if len(msg.data) >= 2:
            mode1, mode2 = msg.data[:2]
            # 情况1: (-1, -1) 表示未启动/未初始化状态 (无条件处理，不清除错误标志)
            # if mode1 == -1 and mode2 == -1 and self.robot_error == True:
            if mode1 == -1 and mode2 == -1:
                #self.get_logger().info('接收到 (-1,-1) 状态，标记机器人为未启动/未初始化')
                self.robot_started = False
                self.current_mode = -1
                self.robot_error = False
                
            # 情况1-2: 正常且一致的模式 (0,1,2,3)
            elif mode1 == 0 and mode2 == 0:
                    #self.get_logger().info('接收到 (0,0) 状态，标记机器人为待机模式')
                    self.robot_error = False
                    self.current_mode = 0

            # 情况2: 正常且一致的模式 (0,1,2,3)
            elif mode1 == mode2 and mode1 in [0, 1, 2, 3]:
                # 更新机器人模式
                self.robot_error = False
                old_mode = self.current_mode
                self.current_mode = mode1
                if old_mode != self.current_mode:
                    #self.get_logger().info(f'机器人模式从 {old_mode} 更新为: {self.current_mode}')
                    pass
                
                # 如果模式有效且不是未初始化状态，则认为机器人已启动
                if not self.robot_started:
                    self.robot_started = True
                    #self.get_logger().info('通过话题检测到机器人已启动')
            elif mode1 != mode2:
                # 机器人错误检测：两个模式数值不相等表示机器人出现错误
                self.get_logger().error(f'机器人状态错误检测: mode1={mode1}, mode2={mode2} 不相等，机器人需要重启！')
                self.robot_started = False  # 标记机器人为未启动状态
                self.current_mode = -1  # 重置模式为未初始化状态
                
                # 设置错误状态信息
                self.robot_error = True
                import datetime
                self.last_error_time = datetime.datetime.now().isoformat()
                self.error_message = f"检测到内部状态不一致: mode1={mode1}, mode2={mode2}"
                
                self.get_logger().error('机器人状态已重置，需要手动重启机器人111')
            else:
                # 其它相等但不在有效列表且不是 (-1,-1) 的值，视为无效
                self.get_logger().warning(f'接收到无效的模式数据: mode1={mode1}, mode2={mode2}')
        else:
            self.get_logger().warning(f'接收到的模式数据长度不足: {len(msg.data)}，需要至少2个数据')

    def set_mode(self, mode):
        """调用Int服务设置机器人模式"""
        self.get_logger().info(f'设置机器人模式: {mode}')
        
        # 检查服务是否可用
        if not self.mode_client.wait_for_service(timeout_sec=1.0):
            error_msg = '服务不可用: /set_mode'
            self.get_logger().error(error_msg)
            return {"success": False, "error": error_msg}
        
        try:
            # 创建请求
            request = Int.Request()
            request.data = mode
            
            # 发送请求并等待响应
            future = self.mode_client.call_async(request)
            rclpy.spin_until_future_complete(self, future, timeout_sec=2.0)
            if future.done():
                response = future.result()
                if response.success:
                    # 直接更新当前模式状态，确保前端轮询能立即获取到最新值
                    self.current_mode = mode
                    self.get_logger().info(f'模式已更新为: {mode}')
                    return {"success": True, "mode": mode}
                else:
                    return {"success": False, "error": f"服务调用失败, 错误码: {response.error_code}"}
            else:
                return {"success": False, "error": "服务调用超时"}
        except Exception as e:
            error_msg = f"设置机器人模式时发生错误: {str(e)}"
            self.get_logger().error(error_msg)
            return {"success": False, "error": error_msg}
            
    def start_robot(self):
        """调用Trigger服务启动机器人"""
        self.get_logger().info('启动机器人')
        
        # 如果机器人已启动，直接返回
        if self.robot_started:
            self.get_logger().info('机器人已经处于启动状态')
            return {"success": True, "message": "机器人已经处于启动状态", "already_started": True}
            
        # 检查服务是否可用
        if not self.start_robot_client.wait_for_service(timeout_sec=1.0):
            error_msg = '服务不可用: /set_ready'
            self.get_logger().error(error_msg)
            return {"success": False, "message": error_msg}
        
        try:
            # 创建请求
            request = Trigger.Request()
            
            # 发送请求并等待响应
            future = self.start_robot_client.call_async(request)
            rclpy.spin_until_future_complete(self, future, timeout_sec=2.0)
            if future.done():
                response = future.result()
                if response.success:
                    self.robot_started = True  # 更新启动状态
                    # 清除错误状态
                    self.robot_error = False
                    self.last_error_time = None
                    self.error_message = ""
                    return {"success": True, "message": response.message}
                else:
                    return {"success": False, "message": response.message}
            else:
                return {"success": False, "message": "服务调用超时"}
        except Exception as e:
            error_msg = f"启动机器人时发生错误: {str(e)}"
            self.get_logger().error(error_msg)
            return {"success": False, "message": error_msg}
    
    def set_vel_ratio(self, speed_factor):
        """调用Int服务设置机器人速度因子"""
        self.get_logger().info(f'设置机器人速度因子: {speed_factor}')
        
        # 检查输入是否有效
        if speed_factor < 0:
            error_msg = f'无效的速度因子值: {speed_factor}, 必须大于0'
            self.get_logger().error(error_msg)
            return {"success": False, "error": error_msg}
        
        # 检查服务是否可用
        if not self.speed_client.wait_for_service(timeout_sec=1.0):
            error_msg = '服务不可用: /set_vel_ratio'
            self.get_logger().error(error_msg)
            return {"success": False, "error": error_msg}
        
        try:
            # 创建请求
            request = Int.Request()
            # 转换float为int，因为Int.srv使用int64
            # 将速度因子乘以100保存为整数，保留两位小数精度
            request.data = int(speed_factor)
            self.get_logger().warning(f'request.data ={request.data }')
            
            # 发送请求并等待响应
            future = self.speed_client.call_async(request)
            rclpy.spin_until_future_complete(self, future, timeout_sec=2.0)
            if future.done():
                response = future.result()
                if response.success:
                    self.current_speed_factor = speed_factor
                    return {"success": True, "speed_factor": speed_factor}
                else:
                    return {"success": False, "error": f"服务调用失败, 错误码: {response.error_code}"}
            else:
                return {"success": False, "error": "服务调用超时"}
        except Exception as e:
            error_msg = f"设置机器人速度因子时发生错误: {str(e)}"
            self.get_logger().error(error_msg)
            return {"success": False, "error": error_msg}
    
    def home_arm(self):
        """调用Trigger服务回家机器人臂"""
        self.get_logger().info('执行手臂回家命令')
        
        # 检查服务是否可用
        if not self.home_arm_client.wait_for_service(timeout_sec=1.0):
            error_msg = '服务不可用: /control/home_arm'
            self.get_logger().error(error_msg)
            return {"success": False, "message": error_msg}
        
        try:
            # 创建请求
            request = Trigger.Request()
            
            # 发送请求并等待响应
            future = self.home_arm_client.call_async(request)
            rclpy.spin_until_future_complete(self, future, timeout_sec=2.0)
            if future.done():
                response = future.result()
                if response.success:
                    self.get_logger().info('手臂成功回家')
                    return {"success": True, "message": response.message}
                else:
                    return {"success": False, "message": response.message}
            else:
                return {"success": False, "message": "服务调用超时"}
        except Exception as e:
            error_msg = f"执行手臂回家命令时发生错误: {str(e)}"
            self.get_logger().error(error_msg)
            return {"success": False, "message": error_msg}

    def reset_grippers(self):
        """调用Trigger服务重置夹爪"""
        self.get_logger().info('执行重置夹爪命令')
        
        # 检查服务是否可用
        if not self.reset_grippers_client.wait_for_service(timeout_sec=1.0):
            error_msg = '服务不可用: /control/reset_grippers'
            self.get_logger().error(error_msg)
            return {"success": False, "message": error_msg}
        
        try:
            request = Trigger.Request()
            future = self.reset_grippers_client.call_async(request)
            rclpy.spin_until_future_complete(self, future, timeout_sec=2.0)
            if future.done():
                response = future.result()
                if response.success:
                    self.get_logger().info('夹爪重置成功')
                    return {"success": True, "message": response.message}
                else:
                    return {"success": False, "message": response.message}
            else:
                return {"success": False, "message": "服务调用超时"}
        except Exception as e:
            error_msg = f"执行重置夹爪命令时发生错误: {str(e)}"
            self.get_logger().error(error_msg)
            return {"success": False, "message": error_msg}

# ROS2线程函数
def ros2_thread():
    global mode_node
    rclpy.init()
    mode_node = RobotModeService()
    rclpy.spin(mode_node)
    rclpy.shutdown()

def main():
    # 启动ROS2线程
    t = threading.Thread(target=ros2_thread, daemon=True)
    t.start()
    # 启动FastAPI服务
    # Disable uvicorn access logs to avoid noisy per-request GET INFO lines
    uvicorn.run(app, host="0.0.0.0", port=8001, access_log=False, log_level="debug")

if __name__ == '__main__':
    main()
