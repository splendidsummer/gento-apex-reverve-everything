#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};


#[link(name = "wujihand_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__msg__HandDiagnostics() -> *const std::ffi::c_void;
}

#[link(name = "wujihand_msgs__rosidl_generator_c")]
extern "C" {
    fn wujihand_msgs__msg__HandDiagnostics__init(msg: *mut HandDiagnostics) -> bool;
    fn wujihand_msgs__msg__HandDiagnostics__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<HandDiagnostics>, size: usize) -> bool;
    fn wujihand_msgs__msg__HandDiagnostics__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<HandDiagnostics>);
    fn wujihand_msgs__msg__HandDiagnostics__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<HandDiagnostics>, out_seq: *mut rosidl_runtime_rs::Sequence<HandDiagnostics>) -> bool;
}

// Corresponds to wujihand_msgs__msg__HandDiagnostics
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct HandDiagnostics {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,

    /// Hand identification
    /// "left" or "right"
    pub handedness: rosidl_runtime_rs::String,

    /// System status
    pub system_temperature: f32,


    // This member is not documented.
    #[allow(missing_docs)]
    pub input_voltage: f32,

    /// Joint diagnostics (20 joints: 5 fingers x 4 joints)
    /// Order: thumb(0-3), index(4-7), middle(8-11), ring(12-15), little(16-19)
    /// Each finger: mcp_abd, mcp_flex, pip, dip
    pub joint_temperatures: [f32; 20],


    // This member is not documented.
    #[allow(missing_docs)]
    pub error_codes: [u32; 20],

    /// Last successful enable request, NOT measured hardware state
    pub enabled: [bool; 20],

    /// Current effort limit settings (A)
    pub effort_limits: [f32; 20],

}



impl Default for HandDiagnostics {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !wujihand_msgs__msg__HandDiagnostics__init(&mut msg as *mut _) {
        panic!("Call to wujihand_msgs__msg__HandDiagnostics__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for HandDiagnostics {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__msg__HandDiagnostics__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__msg__HandDiagnostics__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__msg__HandDiagnostics__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for HandDiagnostics {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for HandDiagnostics where Self: Sized {
  const TYPE_NAME: &'static str = "wujihand_msgs/msg/HandDiagnostics";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__msg__HandDiagnostics() }
  }
}


