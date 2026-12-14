# generated from rosidl_generator_py/resource/_idl.py.em
# with input from wujihand_msgs:msg/HandDiagnostics.idl
# generated code does not contain a copyright notice


# Import statements for member types

import builtins  # noqa: E402, I100

import math  # noqa: E402, I100

# Member 'joint_temperatures'
# Member 'error_codes'
# Member 'effort_limits'
import numpy  # noqa: E402, I100

import rosidl_parser.definition  # noqa: E402, I100


class Metaclass_HandDiagnostics(type):
    """Metaclass of message 'HandDiagnostics'."""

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
            module = import_type_support('wujihand_msgs')
        except ImportError:
            import logging
            import traceback
            logger = logging.getLogger(
                'wujihand_msgs.msg.HandDiagnostics')
            logger.debug(
                'Failed to import needed modules for type support:\n' +
                traceback.format_exc())
        else:
            cls._CREATE_ROS_MESSAGE = module.create_ros_message_msg__msg__hand_diagnostics
            cls._CONVERT_FROM_PY = module.convert_from_py_msg__msg__hand_diagnostics
            cls._CONVERT_TO_PY = module.convert_to_py_msg__msg__hand_diagnostics
            cls._TYPE_SUPPORT = module.type_support_msg__msg__hand_diagnostics
            cls._DESTROY_ROS_MESSAGE = module.destroy_ros_message_msg__msg__hand_diagnostics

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


class HandDiagnostics(metaclass=Metaclass_HandDiagnostics):
    """Message class 'HandDiagnostics'."""

    __slots__ = [
        '_header',
        '_handedness',
        '_system_temperature',
        '_input_voltage',
        '_joint_temperatures',
        '_error_codes',
        '_enabled',
        '_effort_limits',
    ]

    _fields_and_field_types = {
        'header': 'std_msgs/Header',
        'handedness': 'string',
        'system_temperature': 'float',
        'input_voltage': 'float',
        'joint_temperatures': 'float[20]',
        'error_codes': 'uint32[20]',
        'enabled': 'boolean[20]',
        'effort_limits': 'float[20]',
    }

    SLOT_TYPES = (
        rosidl_parser.definition.NamespacedType(['std_msgs', 'msg'], 'Header'),  # noqa: E501
        rosidl_parser.definition.UnboundedString(),  # noqa: E501
        rosidl_parser.definition.BasicType('float'),  # noqa: E501
        rosidl_parser.definition.BasicType('float'),  # noqa: E501
        rosidl_parser.definition.Array(rosidl_parser.definition.BasicType('float'), 20),  # noqa: E501
        rosidl_parser.definition.Array(rosidl_parser.definition.BasicType('uint32'), 20),  # noqa: E501
        rosidl_parser.definition.Array(rosidl_parser.definition.BasicType('boolean'), 20),  # noqa: E501
        rosidl_parser.definition.Array(rosidl_parser.definition.BasicType('float'), 20),  # noqa: E501
    )

    def __init__(self, **kwargs):
        assert all('_' + key in self.__slots__ for key in kwargs.keys()), \
            'Invalid arguments passed to constructor: %s' % \
            ', '.join(sorted(k for k in kwargs.keys() if '_' + k not in self.__slots__))
        from std_msgs.msg import Header
        self.header = kwargs.get('header', Header())
        self.handedness = kwargs.get('handedness', str())
        self.system_temperature = kwargs.get('system_temperature', float())
        self.input_voltage = kwargs.get('input_voltage', float())
        if 'joint_temperatures' not in kwargs:
            self.joint_temperatures = numpy.zeros(20, dtype=numpy.float32)
        else:
            self.joint_temperatures = kwargs.get('joint_temperatures')
        if 'error_codes' not in kwargs:
            self.error_codes = numpy.zeros(20, dtype=numpy.uint32)
        else:
            self.error_codes = kwargs.get('error_codes')
        self.enabled = kwargs.get(
            'enabled',
            [bool() for x in range(20)]
        )
        if 'effort_limits' not in kwargs:
            self.effort_limits = numpy.zeros(20, dtype=numpy.float32)
        else:
            self.effort_limits = kwargs.get('effort_limits')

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
        if self.handedness != other.handedness:
            return False
        if self.system_temperature != other.system_temperature:
            return False
        if self.input_voltage != other.input_voltage:
            return False
        if any(self.joint_temperatures != other.joint_temperatures):
            return False
        if any(self.error_codes != other.error_codes):
            return False
        if self.enabled != other.enabled:
            return False
        if any(self.effort_limits != other.effort_limits):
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
    def handedness(self):
        """Message field 'handedness'."""
        return self._handedness

    @handedness.setter
    def handedness(self, value):
        if __debug__:
            assert \
                isinstance(value, str), \
                "The 'handedness' field must be of type 'str'"
        self._handedness = value

    @builtins.property
    def system_temperature(self):
        """Message field 'system_temperature'."""
        return self._system_temperature

    @system_temperature.setter
    def system_temperature(self, value):
        if __debug__:
            assert \
                isinstance(value, float), \
                "The 'system_temperature' field must be of type 'float'"
            assert not (value < -3.402823466e+38 or value > 3.402823466e+38) or math.isinf(value), \
                "The 'system_temperature' field must be a float in [-3.402823466e+38, 3.402823466e+38]"
        self._system_temperature = value

    @builtins.property
    def input_voltage(self):
        """Message field 'input_voltage'."""
        return self._input_voltage

    @input_voltage.setter
    def input_voltage(self, value):
        if __debug__:
            assert \
                isinstance(value, float), \
                "The 'input_voltage' field must be of type 'float'"
            assert not (value < -3.402823466e+38 or value > 3.402823466e+38) or math.isinf(value), \
                "The 'input_voltage' field must be a float in [-3.402823466e+38, 3.402823466e+38]"
        self._input_voltage = value

    @builtins.property
    def joint_temperatures(self):
        """Message field 'joint_temperatures'."""
        return self._joint_temperatures

    @joint_temperatures.setter
    def joint_temperatures(self, value):
        if isinstance(value, numpy.ndarray):
            assert value.dtype == numpy.float32, \
                "The 'joint_temperatures' numpy.ndarray() must have the dtype of 'numpy.float32'"
            assert value.size == 20, \
                "The 'joint_temperatures' numpy.ndarray() must have a size of 20"
            self._joint_temperatures = value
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
                 len(value) == 20 and
                 all(isinstance(v, float) for v in value) and
                 all(not (val < -3.402823466e+38 or val > 3.402823466e+38) or math.isinf(val) for val in value)), \
                "The 'joint_temperatures' field must be a set or sequence with length 20 and each value of type 'float' and each float in [-340282346600000016151267322115014000640.000000, 340282346600000016151267322115014000640.000000]"
        self._joint_temperatures = numpy.array(value, dtype=numpy.float32)

    @builtins.property
    def error_codes(self):
        """Message field 'error_codes'."""
        return self._error_codes

    @error_codes.setter
    def error_codes(self, value):
        if isinstance(value, numpy.ndarray):
            assert value.dtype == numpy.uint32, \
                "The 'error_codes' numpy.ndarray() must have the dtype of 'numpy.uint32'"
            assert value.size == 20, \
                "The 'error_codes' numpy.ndarray() must have a size of 20"
            self._error_codes = value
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
                 len(value) == 20 and
                 all(isinstance(v, int) for v in value) and
                 all(val >= 0 and val < 4294967296 for val in value)), \
                "The 'error_codes' field must be a set or sequence with length 20 and each value of type 'int' and each unsigned integer in [0, 4294967295]"
        self._error_codes = numpy.array(value, dtype=numpy.uint32)

    @builtins.property
    def enabled(self):
        """Message field 'enabled'."""
        return self._enabled

    @enabled.setter
    def enabled(self, value):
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
                 len(value) == 20 and
                 all(isinstance(v, bool) for v in value) and
                 True), \
                "The 'enabled' field must be a set or sequence with length 20 and each value of type 'bool'"
        self._enabled = value

    @builtins.property
    def effort_limits(self):
        """Message field 'effort_limits'."""
        return self._effort_limits

    @effort_limits.setter
    def effort_limits(self, value):
        if isinstance(value, numpy.ndarray):
            assert value.dtype == numpy.float32, \
                "The 'effort_limits' numpy.ndarray() must have the dtype of 'numpy.float32'"
            assert value.size == 20, \
                "The 'effort_limits' numpy.ndarray() must have a size of 20"
            self._effort_limits = value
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
                 len(value) == 20 and
                 all(isinstance(v, float) for v in value) and
                 all(not (val < -3.402823466e+38 or val > 3.402823466e+38) or math.isinf(val) for val in value)), \
                "The 'effort_limits' field must be a set or sequence with length 20 and each value of type 'float' and each float in [-340282346600000016151267322115014000640.000000, 340282346600000016151267322115014000640.000000]"
        self._effort_limits = numpy.array(value, dtype=numpy.float32)
