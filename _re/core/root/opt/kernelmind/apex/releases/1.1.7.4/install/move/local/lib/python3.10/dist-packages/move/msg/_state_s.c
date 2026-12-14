// generated from rosidl_generator_py/resource/_idl_support.c.em
// with input from move:msg/State.idl
// generated code does not contain a copyright notice
#define NPY_NO_DEPRECATED_API NPY_1_7_API_VERSION
#include <Python.h>
#include <stdbool.h>
#ifndef _WIN32
# pragma GCC diagnostic push
# pragma GCC diagnostic ignored "-Wunused-function"
#endif
#include "numpy/ndarrayobject.h"
#ifndef _WIN32
# pragma GCC diagnostic pop
#endif
#include "rosidl_runtime_c/visibility_control.h"
#include "move/msg/detail/state__struct.h"
#include "move/msg/detail/state__functions.h"

#include "rosidl_runtime_c/primitives_sequence.h"
#include "rosidl_runtime_c/primitives_sequence_functions.h"

// Nested array functions includes
#include "geometry_msgs/msg/detail/point__functions.h"
// end nested array functions include
ROSIDL_GENERATOR_C_IMPORT
bool std_msgs__msg__header__convert_from_py(PyObject * _pymsg, void * _ros_message);
ROSIDL_GENERATOR_C_IMPORT
PyObject * std_msgs__msg__header__convert_to_py(void * raw_ros_message);
ROSIDL_GENERATOR_C_IMPORT
bool geometry_msgs__msg__twist__convert_from_py(PyObject * _pymsg, void * _ros_message);
ROSIDL_GENERATOR_C_IMPORT
PyObject * geometry_msgs__msg__twist__convert_to_py(void * raw_ros_message);
ROSIDL_GENERATOR_C_IMPORT
bool geometry_msgs__msg__pose__convert_from_py(PyObject * _pymsg, void * _ros_message);
ROSIDL_GENERATOR_C_IMPORT
PyObject * geometry_msgs__msg__pose__convert_to_py(void * raw_ros_message);
ROSIDL_GENERATOR_C_IMPORT
bool geometry_msgs__msg__point__convert_from_py(PyObject * _pymsg, void * _ros_message);
ROSIDL_GENERATOR_C_IMPORT
PyObject * geometry_msgs__msg__point__convert_to_py(void * raw_ros_message);

ROSIDL_GENERATOR_C_EXPORT
bool move__msg__state__convert_from_py(PyObject * _pymsg, void * _ros_message)
{
  // check that the passed message is of the expected Python class
  {
    char full_classname_dest[22];
    {
      char * class_name = NULL;
      char * module_name = NULL;
      {
        PyObject * class_attr = PyObject_GetAttrString(_pymsg, "__class__");
        if (class_attr) {
          PyObject * name_attr = PyObject_GetAttrString(class_attr, "__name__");
          if (name_attr) {
            class_name = (char *)PyUnicode_1BYTE_DATA(name_attr);
            Py_DECREF(name_attr);
          }
          PyObject * module_attr = PyObject_GetAttrString(class_attr, "__module__");
          if (module_attr) {
            module_name = (char *)PyUnicode_1BYTE_DATA(module_attr);
            Py_DECREF(module_attr);
          }
          Py_DECREF(class_attr);
        }
      }
      if (!class_name || !module_name) {
        return false;
      }
      snprintf(full_classname_dest, sizeof(full_classname_dest), "%s.%s", module_name, class_name);
    }
    assert(strncmp("move.msg._state.State", full_classname_dest, 21) == 0);
  }
  move__msg__State * ros_message = _ros_message;
  {  // header
    PyObject * field = PyObject_GetAttrString(_pymsg, "header");
    if (!field) {
      return false;
    }
    if (!std_msgs__msg__header__convert_from_py(field, &ros_message->header)) {
      Py_DECREF(field);
      return false;
    }
    Py_DECREF(field);
  }
  {  // speed
    PyObject * field = PyObject_GetAttrString(_pymsg, "speed");
    if (!field) {
      return false;
    }
    if (!geometry_msgs__msg__twist__convert_from_py(field, &ros_message->speed)) {
      Py_DECREF(field);
      return false;
    }
    Py_DECREF(field);
  }
  {  // odometry
    PyObject * field = PyObject_GetAttrString(_pymsg, "odometry");
    if (!field) {
      return false;
    }
    if (!geometry_msgs__msg__pose__convert_from_py(field, &ros_message->odometry)) {
      Py_DECREF(field);
      return false;
    }
    Py_DECREF(field);
  }
  {  // is_soft_auto
    PyObject * field = PyObject_GetAttrString(_pymsg, "is_soft_auto");
    if (!field) {
      return false;
    }
    assert(PyBool_Check(field));
    ros_message->is_soft_auto = (Py_True == field);
    Py_DECREF(field);
  }
  {  // is_hard_auto
    PyObject * field = PyObject_GetAttrString(_pymsg, "is_hard_auto");
    if (!field) {
      return false;
    }
    assert(PyBool_Check(field));
    ros_message->is_hard_auto = (Py_True == field);
    Py_DECREF(field);
  }
  {  // is_joystick_on
    PyObject * field = PyObject_GetAttrString(_pymsg, "is_joystick_on");
    if (!field) {
      return false;
    }
    assert(PyBool_Check(field));
    ros_message->is_joystick_on = (Py_True == field);
    Py_DECREF(field);
  }
  {  // is_handle_on
    PyObject * field = PyObject_GetAttrString(_pymsg, "is_handle_on");
    if (!field) {
      return false;
    }
    assert(PyBool_Check(field));
    ros_message->is_handle_on = (Py_True == field);
    Py_DECREF(field);
  }
  {  // is_parking_mode
    PyObject * field = PyObject_GetAttrString(_pymsg, "is_parking_mode");
    if (!field) {
      return false;
    }
    assert(PyBool_Check(field));
    ros_message->is_parking_mode = (Py_True == field);
    Py_DECREF(field);
  }
  {  // is_avoid
    PyObject * field = PyObject_GetAttrString(_pymsg, "is_avoid");
    if (!field) {
      return false;
    }
    assert(PyBool_Check(field));
    ros_message->is_avoid = (Py_True == field);
    Py_DECREF(field);
  }
  {  // avoid_points
    PyObject * field = PyObject_GetAttrString(_pymsg, "avoid_points");
    if (!field) {
      return false;
    }
    PyObject * seq_field = PySequence_Fast(field, "expected a sequence in 'avoid_points'");
    if (!seq_field) {
      Py_DECREF(field);
      return false;
    }
    Py_ssize_t size = PySequence_Size(field);
    if (-1 == size) {
      Py_DECREF(seq_field);
      Py_DECREF(field);
      return false;
    }
    if (!geometry_msgs__msg__Point__Sequence__init(&(ros_message->avoid_points), size)) {
      PyErr_SetString(PyExc_RuntimeError, "unable to create geometry_msgs__msg__Point__Sequence ros_message");
      Py_DECREF(seq_field);
      Py_DECREF(field);
      return false;
    }
    geometry_msgs__msg__Point * dest = ros_message->avoid_points.data;
    for (Py_ssize_t i = 0; i < size; ++i) {
      if (!geometry_msgs__msg__point__convert_from_py(PySequence_Fast_GET_ITEM(seq_field, i), &dest[i])) {
        Py_DECREF(seq_field);
        Py_DECREF(field);
        return false;
      }
    }
    Py_DECREF(seq_field);
    Py_DECREF(field);
  }

  return true;
}

ROSIDL_GENERATOR_C_EXPORT
PyObject * move__msg__state__convert_to_py(void * raw_ros_message)
{
  /* NOTE(esteve): Call constructor of State */
  PyObject * _pymessage = NULL;
  {
    PyObject * pymessage_module = PyImport_ImportModule("move.msg._state");
    assert(pymessage_module);
    PyObject * pymessage_class = PyObject_GetAttrString(pymessage_module, "State");
    assert(pymessage_class);
    Py_DECREF(pymessage_module);
    _pymessage = PyObject_CallObject(pymessage_class, NULL);
    Py_DECREF(pymessage_class);
    if (!_pymessage) {
      return NULL;
    }
  }
  move__msg__State * ros_message = (move__msg__State *)raw_ros_message;
  {  // header
    PyObject * field = NULL;
    field = std_msgs__msg__header__convert_to_py(&ros_message->header);
    if (!field) {
      return NULL;
    }
    {
      int rc = PyObject_SetAttrString(_pymessage, "header", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }
  {  // speed
    PyObject * field = NULL;
    field = geometry_msgs__msg__twist__convert_to_py(&ros_message->speed);
    if (!field) {
      return NULL;
    }
    {
      int rc = PyObject_SetAttrString(_pymessage, "speed", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }
  {  // odometry
    PyObject * field = NULL;
    field = geometry_msgs__msg__pose__convert_to_py(&ros_message->odometry);
    if (!field) {
      return NULL;
    }
    {
      int rc = PyObject_SetAttrString(_pymessage, "odometry", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }
  {  // is_soft_auto
    PyObject * field = NULL;
    field = PyBool_FromLong(ros_message->is_soft_auto ? 1 : 0);
    {
      int rc = PyObject_SetAttrString(_pymessage, "is_soft_auto", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }
  {  // is_hard_auto
    PyObject * field = NULL;
    field = PyBool_FromLong(ros_message->is_hard_auto ? 1 : 0);
    {
      int rc = PyObject_SetAttrString(_pymessage, "is_hard_auto", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }
  {  // is_joystick_on
    PyObject * field = NULL;
    field = PyBool_FromLong(ros_message->is_joystick_on ? 1 : 0);
    {
      int rc = PyObject_SetAttrString(_pymessage, "is_joystick_on", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }
  {  // is_handle_on
    PyObject * field = NULL;
    field = PyBool_FromLong(ros_message->is_handle_on ? 1 : 0);
    {
      int rc = PyObject_SetAttrString(_pymessage, "is_handle_on", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }
  {  // is_parking_mode
    PyObject * field = NULL;
    field = PyBool_FromLong(ros_message->is_parking_mode ? 1 : 0);
    {
      int rc = PyObject_SetAttrString(_pymessage, "is_parking_mode", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }
  {  // is_avoid
    PyObject * field = NULL;
    field = PyBool_FromLong(ros_message->is_avoid ? 1 : 0);
    {
      int rc = PyObject_SetAttrString(_pymessage, "is_avoid", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }
  {  // avoid_points
    PyObject * field = NULL;
    size_t size = ros_message->avoid_points.size;
    field = PyList_New(size);
    if (!field) {
      return NULL;
    }
    geometry_msgs__msg__Point * item;
    for (size_t i = 0; i < size; ++i) {
      item = &(ros_message->avoid_points.data[i]);
      PyObject * pyitem = geometry_msgs__msg__point__convert_to_py(item);
      if (!pyitem) {
        Py_DECREF(field);
        return NULL;
      }
      int rc = PyList_SetItem(field, i, pyitem);
      (void)rc;
      assert(rc == 0);
    }
    assert(PySequence_Check(field));
    {
      int rc = PyObject_SetAttrString(_pymessage, "avoid_points", field);
      Py_DECREF(field);
      if (rc) {
        return NULL;
      }
    }
  }

  // ownership of _pymessage is transferred to the caller
  return _pymessage;
}
