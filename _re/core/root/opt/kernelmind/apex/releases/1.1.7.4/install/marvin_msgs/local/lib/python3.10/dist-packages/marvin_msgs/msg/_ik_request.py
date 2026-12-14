# generated from rosidl_generator_py/resource/_idl.py.em
# with input from marvin_msgs:msg/IKRequest.idl
# generated code does not contain a copyright notice


# Import statements for member types

import builtins  # noqa: E402, I100

import rosidl_parser.definition  # noqa: E402, I100


class Metaclass_IKRequest(type):
    """Metaclass of message 'IKRequest'."""

    _CREATE_ROS_MESSAGE = None
    _CONVERT_FROM_PY = None
    _CONVERT_TO_PY = None
    _DESTROY_ROS_MESSAGE = None
    _TYPE_SUPPORT = None

    __constants = {
    }

    @classmethod
    def __import_type_support__(cls):
        try:
            from rosidl_generator_py import import_type_support
            module = import_type_support('marvin_msgs')
        except ImportError:
            import logging
            import traceback
            logger = logging.getLogger(
                'marvin_msgs.msg.IKRequest')
            logger.debug(
                'Failed to import needed modules for type support:\n' +
                traceback.format_exc())
        else:
            cls._CREATE_ROS_MESSAGE = module.create_ros_message_msg__msg__ik_request
            cls._CONVERT_FROM_PY = module.convert_from_py_msg__msg__ik_request
            cls._CONVERT_TO_PY = module.convert_to_py_msg__msg__ik_request
            cls._TYPE_SUPPORT = module.type_support_msg__msg__ik_request
            cls._DESTROY_ROS_MESSAGE = module.destroy_ros_message_msg__msg__ik_request

            from geometry_msgs.msg import Pose
            if Pose.__class__._TYPE_SUPPORT is None:
                Pose.__class__.__import_type_support__()

            from sensor_msgs.msg import JointState
            if JointState.__class__._TYPE_SUPPORT is None:
                JointState.__class__.__import_type_support__()

            from std_msgs.msg import Header
            if Header.__class__._TYPE_SUPPORT is None:
                Header.__class__.__import_type_support__()

    @classmethod
    def __prepare__(cls, name, bases, **kwargs):
        # list constant names here so that they appear in the help text of
        # the message class under "Data and other attributes defined here:"
        # as well as populate each message instance
        return {
        }


class IKRequest(metaclass=Metaclass_IKRequest):
    """Message class 'IKRequest'."""

    __slots__ = [
        '_header',
        '_left_hand_pose',
        '_right_hand_pose',
        '_left_elbow_pose',
        '_right_elbow_pose',
        '_torso_pose',
        '_head_pose',
        '_pelvis_pose',
        '_left_foot_pose',
        '_right_foot_pose',
        '_left_knee_pose',
        '_right_knee_pose',
        '_available',
        '_joint_state',
    ]

    _fields_and_field_types = {
        'header': 'std_msgs/Header',
        'left_hand_pose': 'geometry_msgs/Pose',
        'right_hand_pose': 'geometry_msgs/Pose',
        'left_elbow_pose': 'geometry_msgs/Pose',
        'right_elbow_pose': 'geometry_msgs/Pose',
        'torso_pose': 'geometry_msgs/Pose',
        'head_pose': 'geometry_msgs/Pose',
        'pelvis_pose': 'geometry_msgs/Pose',
        'left_foot_pose': 'geometry_msgs/Pose',
        'right_foot_pose': 'geometry_msgs/Pose',
        'left_knee_pose': 'geometry_msgs/Pose',
        'right_knee_pose': 'geometry_msgs/Pose',
        'available': 'boolean[11]',
        'joint_state': 'sensor_msgs/JointState',
    }

    SLOT_TYPES = (
        rosidl_parser.definition.NamespacedType(['std_msgs', 'msg'], 'Header'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.Array(rosidl_parser.definition.BasicType('boolean'), 11),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['sensor_msgs', 'msg'], 'JointState'),  # noqa: E501
    )

    def __init__(self, **kwargs):
        assert all('_' + key in self.__slots__ for key in kwargs.keys()), \
            'Invalid arguments passed to constructor: %s' % \
            ', '.join(sorted(k for k in kwargs.keys() if '_' + k not in self.__slots__))
        from std_msgs.msg import Header
        self.header = kwargs.get('header', Header())
        from geometry_msgs.msg import Pose
        self.left_hand_pose = kwargs.get('left_hand_pose', Pose())
        from geometry_msgs.msg import Pose
        self.right_hand_pose = kwargs.get('right_hand_pose', Pose())
        from geometry_msgs.msg import Pose
        self.left_elbow_pose = kwargs.get('left_elbow_pose', Pose())
        from geometry_msgs.msg import Pose
        self.right_elbow_pose = kwargs.get('right_elbow_pose', Pose())
        from geometry_msgs.msg import Pose
        self.torso_pose = kwargs.get('torso_pose', Pose())
        from geometry_msgs.msg import Pose
        self.head_pose = kwargs.get('head_pose', Pose())
        from geometry_msgs.msg import Pose
        self.pelvis_pose = kwargs.get('pelvis_pose', Pose())
        from geometry_msgs.msg import Pose
        self.left_foot_pose = kwargs.get('left_foot_pose', Pose())
        from geometry_msgs.msg import Pose
        self.right_foot_pose = kwargs.get('right_foot_pose', Pose())
        from geometry_msgs.msg import Pose
        self.left_knee_pose = kwargs.get('left_knee_pose', Pose())
        from geometry_msgs.msg import Pose
        self.right_knee_pose = kwargs.get('right_knee_pose', Pose())
        self.available = kwargs.get(
            'available',
            [bool() for x in range(11)]
        )
        from sensor_msgs.msg import JointState
        self.joint_state = kwargs.get('joint_state', JointState())

    def __repr__(self):
        typename = self.__class__.__module__.split('.')
        typename.pop()
        typename.append(self.__class__.__name__)
        args = []
        for s, t in zip(self.__slots__, self.SLOT_TYPES):
            field = getattr(self, s)
            fieldstr = repr(field)
            # We use Python array type for fields that can be directly stored
            # in them, and "normal" sequences for everything else.  If it is
            # a type that we store in an array, strip off the 'array' portion.
            if (
                isinstance(t, rosidl_parser.definition.AbstractSequence) and
                isinstance(t.value_type, rosidl_parser.definition.BasicType) and
                t.value_type.typename in ['float', 'double', 'int8', 'uint8', 'int16', 'uint16', 'int32', 'uint32', 'int64', 'uint64']
            ):
                if len(field) == 0:
                    fieldstr = '[]'
                else:
                    assert fieldstr.startswith('array(')
                    prefix = "array('X', "
                    suffix = ')'
                    fieldstr = fieldstr[len(prefix):-len(suffix)]
            args.append(s[1:] + '=' + fieldstr)
        return '%s(%s)' % ('.'.join(typename), ', '.join(args))

    def __eq__(self, other):
        if not isinstance(other, self.__class__):
            return False
        if self.header != other.header:
            return False
        if self.left_hand_pose != other.left_hand_pose:
            return False
        if self.right_hand_pose != other.right_hand_pose:
            return False
        if self.left_elbow_pose != other.left_elbow_pose:
            return False
        if self.right_elbow_pose != other.right_elbow_pose:
            return False
        if self.torso_pose != other.torso_pose:
            return False
        if self.head_pose != other.head_pose:
            return False
        if self.pelvis_pose != other.pelvis_pose:
            return False
        if self.left_foot_pose != other.left_foot_pose:
            return False
        if self.right_foot_pose != other.right_foot_pose:
            return False
        if self.left_knee_pose != other.left_knee_pose:
            return False
        if self.right_knee_pose != other.right_knee_pose:
            return False
        if self.available != other.available:
            return False
        if self.joint_state != other.joint_state:
            return False
        return True

    @classmethod
    def get_fields_and_field_types(cls):
        from copy import copy
        return copy(cls._fields_and_field_types)

    @builtins.property
    def header(self):
        """Message field 'header'."""
        return self._header

    @header.setter
    def header(self, value):
        if __debug__:
            from std_msgs.msg import Header
            assert \
                isinstance(value, Header), \
                "The 'header' field must be a sub message of type 'Header'"
        self._header = value

    @builtins.property
    def left_hand_pose(self):
        """Message field 'left_hand_pose'."""
        return self._left_hand_pose

    @left_hand_pose.setter
    def left_hand_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'left_hand_pose' field must be a sub message of type 'Pose'"
        self._left_hand_pose = value

    @builtins.property
    def right_hand_pose(self):
        """Message field 'right_hand_pose'."""
        return self._right_hand_pose

    @right_hand_pose.setter
    def right_hand_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'right_hand_pose' field must be a sub message of type 'Pose'"
        self._right_hand_pose = value

    @builtins.property
    def left_elbow_pose(self):
        """Message field 'left_elbow_pose'."""
        return self._left_elbow_pose

    @left_elbow_pose.setter
    def left_elbow_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'left_elbow_pose' field must be a sub message of type 'Pose'"
        self._left_elbow_pose = value

    @builtins.property
    def right_elbow_pose(self):
        """Message field 'right_elbow_pose'."""
        return self._right_elbow_pose

    @right_elbow_pose.setter
    def right_elbow_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'right_elbow_pose' field must be a sub message of type 'Pose'"
        self._right_elbow_pose = value

    @builtins.property
    def torso_pose(self):
        """Message field 'torso_pose'."""
        return self._torso_pose

    @torso_pose.setter
    def torso_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'torso_pose' field must be a sub message of type 'Pose'"
        self._torso_pose = value

    @builtins.property
    def head_pose(self):
        """Message field 'head_pose'."""
        return self._head_pose

    @head_pose.setter
    def head_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'head_pose' field must be a sub message of type 'Pose'"
        self._head_pose = value

    @builtins.property
    def pelvis_pose(self):
        """Message field 'pelvis_pose'."""
        return self._pelvis_pose

    @pelvis_pose.setter
    def pelvis_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'pelvis_pose' field must be a sub message of type 'Pose'"
        self._pelvis_pose = value

    @builtins.property
    def left_foot_pose(self):
        """Message field 'left_foot_pose'."""
        return self._left_foot_pose

    @left_foot_pose.setter
    def left_foot_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'left_foot_pose' field must be a sub message of type 'Pose'"
        self._left_foot_pose = value

    @builtins.property
    def right_foot_pose(self):
        """Message field 'right_foot_pose'."""
        return self._right_foot_pose

    @right_foot_pose.setter
    def right_foot_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'right_foot_pose' field must be a sub message of type 'Pose'"
        self._right_foot_pose = value

    @builtins.property
    def left_knee_pose(self):
        """Message field 'left_knee_pose'."""
        return self._left_knee_pose

    @left_knee_pose.setter
    def left_knee_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'left_knee_pose' field must be a sub message of type 'Pose'"
        self._left_knee_pose = value

    @builtins.property
    def right_knee_pose(self):
        """Message field 'right_knee_pose'."""
        return self._right_knee_pose

    @right_knee_pose.setter
    def right_knee_pose(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'right_knee_pose' field must be a sub message of type 'Pose'"
        self._right_knee_pose = value

    @builtins.property
    def available(self):
        """Message field 'available'."""
        return self._available

    @available.setter
    def available(self, value):
        if __debug__:
            from collections.abc import Sequence
            from collections.abc import Set
            from collections import UserList
            from collections import UserString
            assert \
                ((isinstance(value, Sequence) or
                  isinstance(value, Set) or
                  isinstance(value, UserList)) and
                 not isinstance(value, str) and
                 not isinstance(value, UserString) and
                 len(value) == 11 and
                 all(isinstance(v, bool) for v in value) and
                 True), \
                "The 'available' field must be a set or sequence with length 11 and each value of type 'bool'"
        self._available = value

    @builtins.property
    def joint_state(self):
        """Message field 'joint_state'."""
        return self._joint_state

    @joint_state.setter
    def joint_state(self, value):
        if __debug__:
            from sensor_msgs.msg import JointState
            assert \
                isinstance(value, JointState), \
                "The 'joint_state' field must be a sub message of type 'JointState'"
        self._joint_state = value
