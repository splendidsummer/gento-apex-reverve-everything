# generated from rosidl_generator_py/resource/_idl.py.em
# with input from marvin_msgs:msg/VrController.idl
# generated code does not contain a copyright notice


# Import statements for member types

# Member 'left_con_axes'
# Member 'left_con_buttons'
# Member 'right_con_axes'
# Member 'right_con_buttons'
import array  # noqa: E402, I100

import builtins  # noqa: E402, I100

import math  # noqa: E402, I100

import rosidl_parser.definition  # noqa: E402, I100


class Metaclass_VrController(type):
    """Metaclass of message 'VrController'."""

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
                'marvin_msgs.msg.VrController')
            logger.debug(
                'Failed to import needed modules for type support:\n' +
                traceback.format_exc())
        else:
            cls._CREATE_ROS_MESSAGE = module.create_ros_message_msg__msg__vr_controller
            cls._CONVERT_FROM_PY = module.convert_from_py_msg__msg__vr_controller
            cls._CONVERT_TO_PY = module.convert_to_py_msg__msg__vr_controller
            cls._TYPE_SUPPORT = module.type_support_msg__msg__vr_controller
            cls._DESTROY_ROS_MESSAGE = module.destroy_ros_message_msg__msg__vr_controller

            from geometry_msgs.msg import Pose
            if Pose.__class__._TYPE_SUPPORT is None:
                Pose.__class__.__import_type_support__()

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


class VrController(metaclass=Metaclass_VrController):
    """Message class 'VrController'."""

    __slots__ = [
        '_header',
        '_left_hand_pose',
        '_right_hand_pose',
        '_left_con_axes',
        '_left_con_buttons',
        '_right_con_axes',
        '_right_con_buttons',
    ]

    _fields_and_field_types = {
        'header': 'std_msgs/Header',
        'left_hand_pose': 'geometry_msgs/Pose',
        'right_hand_pose': 'geometry_msgs/Pose',
        'left_con_axes': 'sequence<float>',
        'left_con_buttons': 'sequence<int32>',
        'right_con_axes': 'sequence<float>',
        'right_con_buttons': 'sequence<int32>',
    }

    SLOT_TYPES = (
        rosidl_parser.definition.NamespacedType(['std_msgs', 'msg'], 'Header'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.NamespacedType(['geometry_msgs', 'msg'], 'Pose'),  # noqa: E501
        rosidl_parser.definition.UnboundedSequence(rosidl_parser.definition.BasicType('float')),  # noqa: E501
        rosidl_parser.definition.UnboundedSequence(rosidl_parser.definition.BasicType('int32')),  # noqa: E501
        rosidl_parser.definition.UnboundedSequence(rosidl_parser.definition.BasicType('float')),  # noqa: E501
        rosidl_parser.definition.UnboundedSequence(rosidl_parser.definition.BasicType('int32')),  # noqa: E501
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
        self.left_con_axes = array.array('f', kwargs.get('left_con_axes', []))
        self.left_con_buttons = array.array('i', kwargs.get('left_con_buttons', []))
        self.right_con_axes = array.array('f', kwargs.get('right_con_axes', []))
        self.right_con_buttons = array.array('i', kwargs.get('right_con_buttons', []))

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
        if self.left_con_axes != other.left_con_axes:
            return False
        if self.left_con_buttons != other.left_con_buttons:
            return False
        if self.right_con_axes != other.right_con_axes:
            return False
        if self.right_con_buttons != other.right_con_buttons:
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
    def left_con_axes(self):
        """Message field 'left_con_axes'."""
        return self._left_con_axes

    @left_con_axes.setter
    def left_con_axes(self, value):
        if isinstance(value, array.array):
            assert value.typecode == 'f', \
                "The 'left_con_axes' array.array() must have the type code of 'f'"
            self._left_con_axes = value
            return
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
                 all(isinstance(v, float) for v in value) and
                 all(not (val < -3.402823466e+38 or val > 3.402823466e+38) or math.isinf(val) for val in value)), \
                "The 'left_con_axes' field must be a set or sequence and each value of type 'float' and each float in [-340282346600000016151267322115014000640.000000, 340282346600000016151267322115014000640.000000]"
        self._left_con_axes = array.array('f', value)

    @builtins.property
    def left_con_buttons(self):
        """Message field 'left_con_buttons'."""
        return self._left_con_buttons

    @left_con_buttons.setter
    def left_con_buttons(self, value):
        if isinstance(value, array.array):
            assert value.typecode == 'i', \
                "The 'left_con_buttons' array.array() must have the type code of 'i'"
            self._left_con_buttons = value
            return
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
                 all(isinstance(v, int) for v in value) and
                 all(val >= -2147483648 and val < 2147483648 for val in value)), \
                "The 'left_con_buttons' field must be a set or sequence and each value of type 'int' and each integer in [-2147483648, 2147483647]"
        self._left_con_buttons = array.array('i', value)

    @builtins.property
    def right_con_axes(self):
        """Message field 'right_con_axes'."""
        return self._right_con_axes

    @right_con_axes.setter
    def right_con_axes(self, value):
        if isinstance(value, array.array):
            assert value.typecode == 'f', \
                "The 'right_con_axes' array.array() must have the type code of 'f'"
            self._right_con_axes = value
            return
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
                 all(isinstance(v, float) for v in value) and
                 all(not (val < -3.402823466e+38 or val > 3.402823466e+38) or math.isinf(val) for val in value)), \
                "The 'right_con_axes' field must be a set or sequence and each value of type 'float' and each float in [-340282346600000016151267322115014000640.000000, 340282346600000016151267322115014000640.000000]"
        self._right_con_axes = array.array('f', value)

    @builtins.property
    def right_con_buttons(self):
        """Message field 'right_con_buttons'."""
        return self._right_con_buttons

    @right_con_buttons.setter
    def right_con_buttons(self, value):
        if isinstance(value, array.array):
            assert value.typecode == 'i', \
                "The 'right_con_buttons' array.array() must have the type code of 'i'"
            self._right_con_buttons = value
            return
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
                 all(isinstance(v, int) for v in value) and
                 all(val >= -2147483648 and val < 2147483648 for val in value)), \
                "The 'right_con_buttons' field must be a set or sequence and each value of type 'int' and each integer in [-2147483648, 2147483647]"
        self._right_con_buttons = array.array('i', value)
