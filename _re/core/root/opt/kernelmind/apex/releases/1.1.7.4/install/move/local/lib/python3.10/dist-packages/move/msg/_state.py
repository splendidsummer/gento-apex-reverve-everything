# generated from rosidl_generator_py/resource/_idl.py.em
# with input from move:msg/State.idl
# generated code does not contain a copyright notice


# Import statements for member types

import builtins  # noqa: E402, I100

import rosidl_parser.definition  # noqa: E402, I100


class Metaclass_State(type):
    """Metaclass of message 'State'."""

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
            module = import_type_support('move')
        except ImportError:
            import logging
            import traceback
            logger = logging.getLogger(
                'move.msg.State')
            logger.debug(
                'Failed to import needed modules for type support:\n' +
                traceback.format_exc())
        else:
            cls._CREATE_ROS_MESSAGE = module.create_ros_message_msg__msg__state
            cls._CONVERT_FROM_PY = module.convert_from_py_msg__msg__state
            cls._CONVERT_TO_PY = module.convert_to_py_msg__msg__state
            cls._TYPE_SUPPORT = module.type_support_msg__msg__state
            cls._DESTROY_ROS_MESSAGE = module.destroy_ros_message_msg__msg__state

            from geometry_msgs.msg import Point
            if Point.__class__._TYPE_SUPPORT is None:
                Point.__class__.__import_type_support__()

            from geometry_msgs.msg import Pose
            if Pose.__class__._TYPE_SUPPORT is None:
                Pose.__class__.__import_type_support__()

            from geometry_msgs.msg import Twist
            if Twist.__class__._TYPE_SUPPORT is None:
                Twist.__class__.__import_type_support__()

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


class State(metaclass=Metaclass_State):
    """Message class 'State'."""

    __slots__ = [
        '_header',
        '_speed',
        '_odometry',
        '_is_soft_auto',
        '_is_hard_auto',
        '_is_joystick_on',
        '_is_handle_on',
        '_is_parking_mode',
        '_is_avoid',
        '_avoid_points',
    ]

    _fields_and_field_types = {
        'header': 'std_msgs/Header',
        'speed': 'geometry_msgs/Twist',
        'odometry': 'geometry_msgs/Pose',
        'is_soft_auto': 'boolean',
        'is_hard_auto': 'boolean',
        'is_joystick_on': 'boolean',
        'is_handle_on': 'boolean',
        'is_parking_mode': 'boolean',
        'is_avoid': 'boolean',
        'avoid_points': 'sequence<geometry_msgs/Point>',
    }

    SLOT_TYPES = (
        rosidl_parser.definition.NamespacedType(['std_msgs', 'msg'], 'Header'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Twist'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.BasicType('boolean'),  # noqa: E501
        rosidl_parser.definition.BasicType('boolean'),  # noqa: E501
        rosidl_parser.definition.BasicType('boolean'),  # noqa: E501
        rosidl_parser.definition.BasicType('boolean'),  # noqa: E501
        rosidl_parser.definition.BasicType('boolean'),  # noqa: E501
        rosidl_parser.definition.BasicType('boolean'),  # noqa: E501
        rosidl_parser.definition.UnboundedSequence(rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Point')),  # noqa: E501
    )

    def __init__(self, **kwargs):
        assert all('_' + key in self.__slots__ for key in kwargs.keys()), \
            'Invalid arguments passed to constructor: %s' % \
            ', '.join(sorted(k for k in kwargs.keys() if '_' + k not in self.__slots__))
        from std_msgs.msg import Header
        self.header = kwargs.get('header', Header())
        from geometry_msgs.msg import Twist
        self.speed = kwargs.get('speed', Twist())
        from geometry_msgs.msg import Pose
        self.odometry = kwargs.get('odometry', Pose())
        self.is_soft_auto = kwargs.get('is_soft_auto', bool())
        self.is_hard_auto = kwargs.get('is_hard_auto', bool())
        self.is_joystick_on = kwargs.get('is_joystick_on', bool())
        self.is_handle_on = kwargs.get('is_handle_on', bool())
        self.is_parking_mode = kwargs.get('is_parking_mode', bool())
        self.is_avoid = kwargs.get('is_avoid', bool())
        self.avoid_points = kwargs.get('avoid_points', [])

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
        if self.speed != other.speed:
            return False
        if self.odometry != other.odometry:
            return False
        if self.is_soft_auto != other.is_soft_auto:
            return False
        if self.is_hard_auto != other.is_hard_auto:
            return False
        if self.is_joystick_on != other.is_joystick_on:
            return False
        if self.is_handle_on != other.is_handle_on:
            return False
        if self.is_parking_mode != other.is_parking_mode:
            return False
        if self.is_avoid != other.is_avoid:
            return False
        if self.avoid_points != other.avoid_points:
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
    def speed(self):
        """Message field 'speed'."""
        return self._speed

    @speed.setter
    def speed(self, value):
        if __debug__:
            from geometry_msgs.msg import Twist
            assert \
                isinstance(value, Twist), \
                "The 'speed' field must be a sub message of type 'Twist'"
        self._speed = value

    @builtins.property
    def odometry(self):
        """Message field 'odometry'."""
        return self._odometry

    @odometry.setter
    def odometry(self, value):
        if __debug__:
            from geometry_msgs.msg import Pose
            assert \
                isinstance(value, Pose), \
                "The 'odometry' field must be a sub message of type 'Pose'"
        self._odometry = value

    @builtins.property
    def is_soft_auto(self):
        """Message field 'is_soft_auto'."""
        return self._is_soft_auto

    @is_soft_auto.setter
    def is_soft_auto(self, value):
        if __debug__:
            assert \
                isinstance(value, bool), \
                "The 'is_soft_auto' field must be of type 'bool'"
        self._is_soft_auto = value

    @builtins.property
    def is_hard_auto(self):
        """Message field 'is_hard_auto'."""
        return self._is_hard_auto

    @is_hard_auto.setter
    def is_hard_auto(self, value):
        if __debug__:
            assert \
                isinstance(value, bool), \
                "The 'is_hard_auto' field must be of type 'bool'"
        self._is_hard_auto = value

    @builtins.property
    def is_joystick_on(self):
        """Message field 'is_joystick_on'."""
        return self._is_joystick_on

    @is_joystick_on.setter
    def is_joystick_on(self, value):
        if __debug__:
            assert \
                isinstance(value, bool), \
                "The 'is_joystick_on' field must be of type 'bool'"
        self._is_joystick_on = value

    @builtins.property
    def is_handle_on(self):
        """Message field 'is_handle_on'."""
        return self._is_handle_on

    @is_handle_on.setter
    def is_handle_on(self, value):
        if __debug__:
            assert \
                isinstance(value, bool), \
                "The 'is_handle_on' field must be of type 'bool'"
        self._is_handle_on = value

    @builtins.property
    def is_parking_mode(self):
        """Message field 'is_parking_mode'."""
        return self._is_parking_mode

    @is_parking_mode.setter
    def is_parking_mode(self, value):
        if __debug__:
            assert \
                isinstance(value, bool), \
                "The 'is_parking_mode' field must be of type 'bool'"
        self._is_parking_mode = value

    @builtins.property
    def is_avoid(self):
        """Message field 'is_avoid'."""
        return self._is_avoid

    @is_avoid.setter
    def is_avoid(self, value):
        if __debug__:
            assert \
                isinstance(value, bool), \
                "The 'is_avoid' field must be of type 'bool'"
        self._is_avoid = value

    @builtins.property
    def avoid_points(self):
        """Message field 'avoid_points'."""
        return self._avoid_points

    @avoid_points.setter
    def avoid_points(self, value):
        if __debug__:
            from geometry_msgs.msg import Point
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
                 all(isinstance(v, Point) for v in value) and
                 True), \
                "The 'avoid_points' field must be a set or sequence and each value of type 'Point'"
        self._avoid_points = value
