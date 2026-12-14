# generated from rosidl_generator_py/resource/_idl.py.em
# with input from marvin_msgs:msg/RobotFault.idl
# generated code does not contain a copyright notice


# Import statements for member types

# Member 'servo_error_codes'
import array  # noqa: E402, I100

import builtins  # noqa: E402, I100

import rosidl_parser.definition  # noqa: E402, I100


class Metaclass_RobotFault(type):
    """Metaclass of message 'RobotFault'."""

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
                'marvin_msgs.msg.RobotFault')
            logger.debug(
                'Failed to import needed modules for type support:\n' +
                traceback.format_exc())
        else:
            cls._CREATE_ROS_MESSAGE = module.create_ros_message_msg__msg__robot_fault
            cls._CONVERT_FROM_PY = module.convert_from_py_msg__msg__robot_fault
            cls._CONVERT_TO_PY = module.convert_to_py_msg__msg__robot_fault
            cls._TYPE_SUPPORT = module.type_support_msg__msg__robot_fault
            cls._DESTROY_ROS_MESSAGE = module.destroy_ros_message_msg__msg__robot_fault

    @classmethod
    def __prepare__(cls, name, bases, **kwargs):
        # list constant names here so that they appear in the help text of
        # the message class under "Data and other attributes defined here:"
        # as well as populate each message instance
        return {
        }


class RobotFault(metaclass=Metaclass_RobotFault):
    """Message class 'RobotFault'."""

    __slots__ = [
        '_component',
        '_current_state',
        '_commanded_state',
        '_state_error_code',
        '_servo_error_codes',
        '_has_fault',
    ]

    _fields_and_field_types = {
        'component': 'string',
        'current_state': 'uint16',
        'commanded_state': 'uint16',
        'state_error_code': 'uint32',
        'servo_error_codes': 'sequence<uint32>',
        'has_fault': 'boolean',
    }

    SLOT_TYPES = (
        rosidl_parser.definition.UnboundedString(),  # noqa: E501
        rosidl_parser.definition.BasicType('uint16'),  # noqa: E501
        rosidl_parser.definition.BasicType('uint16'),  # noqa: E501
        rosidl_parser.definition.BasicType('uint32'),  # noqa: E501
        rosidl_parser.definition.UnboundedSequence(rosidl_parser.definition.BasicType('uint32')),  # noqa: E501
        rosidl_parser.definition.BasicType('boolean'),  # noqa: E501
    )

    def __init__(self, **kwargs):
        assert all('_' + key in self.__slots__ for key in kwargs.keys()), \
            'Invalid arguments passed to constructor: %s' % \
            ', '.join(sorted(k for k in kwargs.keys() if '_' + k not in self.__slots__))
        self.component = kwargs.get('component', str())
        self.current_state = kwargs.get('current_state', int())
        self.commanded_state = kwargs.get('commanded_state', int())
        self.state_error_code = kwargs.get('state_error_code', int())
        self.servo_error_codes = array.array('I', kwargs.get('servo_error_codes', []))
        self.has_fault = kwargs.get('has_fault', bool())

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
        if self.component != other.component:
            return False
        if self.current_state != other.current_state:
            return False
        if self.commanded_state != other.commanded_state:
            return False
        if self.state_error_code != other.state_error_code:
            return False
        if self.servo_error_codes != other.servo_error_codes:
            return False
        if self.has_fault != other.has_fault:
            return False
        return True

    @classmethod
    def get_fields_and_field_types(cls):
        from copy import copy
        return copy(cls._fields_and_field_types)

    @builtins.property
    def component(self):
        """Message field 'component'."""
        return self._component

    @component.setter
    def component(self, value):
        if __debug__:
            assert \
                isinstance(value, str), \
                "The 'component' field must be of type 'str'"
        self._component = value

    @builtins.property
    def current_state(self):
        """Message field 'current_state'."""
        return self._current_state

    @current_state.setter
    def current_state(self, value):
        if __debug__:
            assert \
                isinstance(value, int), \
                "The 'current_state' field must be of type 'int'"
            assert value >= 0 and value < 65536, \
                "The 'current_state' field must be an unsigned integer in [0, 65535]"
        self._current_state = value

    @builtins.property
    def commanded_state(self):
        """Message field 'commanded_state'."""
        return self._commanded_state

    @commanded_state.setter
    def commanded_state(self, value):
        if __debug__:
            assert \
                isinstance(value, int), \
                "The 'commanded_state' field must be of type 'int'"
            assert value >= 0 and value < 65536, \
                "The 'commanded_state' field must be an unsigned integer in [0, 65535]"
        self._commanded_state = value

    @builtins.property
    def state_error_code(self):
        """Message field 'state_error_code'."""
        return self._state_error_code

    @state_error_code.setter
    def state_error_code(self, value):
        if __debug__:
            assert \
                isinstance(value, int), \
                "The 'state_error_code' field must be of type 'int'"
            assert value >= 0 and value < 4294967296, \
                "The 'state_error_code' field must be an unsigned integer in [0, 4294967295]"
        self._state_error_code = value

    @builtins.property
    def servo_error_codes(self):
        """Message field 'servo_error_codes'."""
        return self._servo_error_codes

    @servo_error_codes.setter
    def servo_error_codes(self, value):
        if isinstance(value, array.array):
            assert value.typecode == 'I', \
                "The 'servo_error_codes' array.array() must have the type code of 'I'"
            self._servo_error_codes = value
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
                 all(val >= 0 and val < 4294967296 for val in value)), \
                "The 'servo_error_codes' field must be a set or sequence and each value of type 'int' and each unsigned integer in [0, 4294967295]"
        self._servo_error_codes = array.array('I', value)

    @builtins.property
    def has_fault(self):
        """Message field 'has_fault'."""
        return self._has_fault

    @has_fault.setter
    def has_fault(self, value):
        if __debug__:
            assert \
                isinstance(value, bool), \
                "The 'has_fault' field must be of type 'bool'"
        self._has_fault = value
