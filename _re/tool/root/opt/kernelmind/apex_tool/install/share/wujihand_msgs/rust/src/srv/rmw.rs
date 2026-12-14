#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};



#[link(name = "wujihand_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__srv__SetEnabled_Request() -> *const std::ffi::c_void;
}

#[link(name = "wujihand_msgs__rosidl_generator_c")]
extern "C" {
    fn wujihand_msgs__srv__SetEnabled_Request__init(msg: *mut SetEnabled_Request) -> bool;
    fn wujihand_msgs__srv__SetEnabled_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<SetEnabled_Request>, size: usize) -> bool;
    fn wujihand_msgs__srv__SetEnabled_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<SetEnabled_Request>);
    fn wujihand_msgs__srv__SetEnabled_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<SetEnabled_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<SetEnabled_Request>) -> bool;
}

// Corresponds to wujihand_msgs__srv__SetEnabled_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetEnabled_Request {
    /// 0-4 (thumb, index, middle, ring, little), 255 for all fingers
    pub finger_id: u8,

    /// 0-3 (mcp_abd, mcp_flex, pip, dip), 255 for all joints
    pub joint_id: u8,

    /// true to enable, false to disable
    pub enabled: bool,

}



impl Default for SetEnabled_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !wujihand_msgs__srv__SetEnabled_Request__init(&mut msg as *mut _) {
        panic!("Call to wujihand_msgs__srv__SetEnabled_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for SetEnabled_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__SetEnabled_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__SetEnabled_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__SetEnabled_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for SetEnabled_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for SetEnabled_Request where Self: Sized {
  const TYPE_NAME: &'static str = "wujihand_msgs/srv/SetEnabled_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__srv__SetEnabled_Request() }
  }
}


#[link(name = "wujihand_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__srv__SetEnabled_Response() -> *const std::ffi::c_void;
}

#[link(name = "wujihand_msgs__rosidl_generator_c")]
extern "C" {
    fn wujihand_msgs__srv__SetEnabled_Response__init(msg: *mut SetEnabled_Response) -> bool;
    fn wujihand_msgs__srv__SetEnabled_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<SetEnabled_Response>, size: usize) -> bool;
    fn wujihand_msgs__srv__SetEnabled_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<SetEnabled_Response>);
    fn wujihand_msgs__srv__SetEnabled_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<SetEnabled_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<SetEnabled_Response>) -> bool;
}

// Corresponds to wujihand_msgs__srv__SetEnabled_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetEnabled_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: rosidl_runtime_rs::String,

}



impl Default for SetEnabled_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !wujihand_msgs__srv__SetEnabled_Response__init(&mut msg as *mut _) {
        panic!("Call to wujihand_msgs__srv__SetEnabled_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for SetEnabled_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__SetEnabled_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__SetEnabled_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__SetEnabled_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for SetEnabled_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for SetEnabled_Response where Self: Sized {
  const TYPE_NAME: &'static str = "wujihand_msgs/srv/SetEnabled_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__srv__SetEnabled_Response() }
  }
}


#[link(name = "wujihand_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__srv__ResetError_Request() -> *const std::ffi::c_void;
}

#[link(name = "wujihand_msgs__rosidl_generator_c")]
extern "C" {
    fn wujihand_msgs__srv__ResetError_Request__init(msg: *mut ResetError_Request) -> bool;
    fn wujihand_msgs__srv__ResetError_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<ResetError_Request>, size: usize) -> bool;
    fn wujihand_msgs__srv__ResetError_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<ResetError_Request>);
    fn wujihand_msgs__srv__ResetError_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<ResetError_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<ResetError_Request>) -> bool;
}

// Corresponds to wujihand_msgs__srv__ResetError_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct ResetError_Request {
    /// 0-4 (thumb, index, middle, ring, little), 255 for all fingers
    pub finger_id: u8,

    /// 0-3 (mcp_abd, mcp_flex, pip, dip), 255 for all joints
    pub joint_id: u8,

}



impl Default for ResetError_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !wujihand_msgs__srv__ResetError_Request__init(&mut msg as *mut _) {
        panic!("Call to wujihand_msgs__srv__ResetError_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for ResetError_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__ResetError_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__ResetError_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__ResetError_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for ResetError_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for ResetError_Request where Self: Sized {
  const TYPE_NAME: &'static str = "wujihand_msgs/srv/ResetError_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__srv__ResetError_Request() }
  }
}


#[link(name = "wujihand_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__srv__ResetError_Response() -> *const std::ffi::c_void;
}

#[link(name = "wujihand_msgs__rosidl_generator_c")]
extern "C" {
    fn wujihand_msgs__srv__ResetError_Response__init(msg: *mut ResetError_Response) -> bool;
    fn wujihand_msgs__srv__ResetError_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<ResetError_Response>, size: usize) -> bool;
    fn wujihand_msgs__srv__ResetError_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<ResetError_Response>);
    fn wujihand_msgs__srv__ResetError_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<ResetError_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<ResetError_Response>) -> bool;
}

// Corresponds to wujihand_msgs__srv__ResetError_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct ResetError_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: rosidl_runtime_rs::String,

}



impl Default for ResetError_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !wujihand_msgs__srv__ResetError_Response__init(&mut msg as *mut _) {
        panic!("Call to wujihand_msgs__srv__ResetError_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for ResetError_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__ResetError_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__ResetError_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { wujihand_msgs__srv__ResetError_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for ResetError_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for ResetError_Response where Self: Sized {
  const TYPE_NAME: &'static str = "wujihand_msgs/srv/ResetError_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__wujihand_msgs__srv__ResetError_Response() }
  }
}






#[link(name = "wujihand_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__wujihand_msgs__srv__SetEnabled() -> *const std::ffi::c_void;
}

// Corresponds to wujihand_msgs__srv__SetEnabled
#[allow(missing_docs, non_camel_case_types)]
pub struct SetEnabled;

impl rosidl_runtime_rs::Service for SetEnabled {
    type Request = SetEnabled_Request;
    type Response = SetEnabled_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__wujihand_msgs__srv__SetEnabled() }
    }
}




#[link(name = "wujihand_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__wujihand_msgs__srv__ResetError() -> *const std::ffi::c_void;
}

// Corresponds to wujihand_msgs__srv__ResetError
#[allow(missing_docs, non_camel_case_types)]
pub struct ResetError;

impl rosidl_runtime_rs::Service for ResetError {
    type Request = ResetError_Request;
    type Response = ResetError_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__wujihand_msgs__srv__ResetError() }
    }
}


