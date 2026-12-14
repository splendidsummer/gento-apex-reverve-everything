#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};



#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__srv__SetControlMode_Request() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__srv__SetControlMode_Request__init(msg: *mut SetControlMode_Request) -> bool;
    fn move__srv__SetControlMode_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<SetControlMode_Request>, size: usize) -> bool;
    fn move__srv__SetControlMode_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<SetControlMode_Request>);
    fn move__srv__SetControlMode_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<SetControlMode_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<SetControlMode_Request>) -> bool;
}

// Corresponds to move__srv__SetControlMode_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetControlMode_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub mode: u8,

}



impl Default for SetControlMode_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__srv__SetControlMode_Request__init(&mut msg as *mut _) {
        panic!("Call to move__srv__SetControlMode_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for SetControlMode_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetControlMode_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetControlMode_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetControlMode_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for SetControlMode_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for SetControlMode_Request where Self: Sized {
  const TYPE_NAME: &'static str = "move/srv/SetControlMode_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__srv__SetControlMode_Request() }
  }
}


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__srv__SetControlMode_Response() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__srv__SetControlMode_Response__init(msg: *mut SetControlMode_Response) -> bool;
    fn move__srv__SetControlMode_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<SetControlMode_Response>, size: usize) -> bool;
    fn move__srv__SetControlMode_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<SetControlMode_Response>);
    fn move__srv__SetControlMode_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<SetControlMode_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<SetControlMode_Response>) -> bool;
}

// Corresponds to move__srv__SetControlMode_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetControlMode_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: u32,


    // This member is not documented.
    #[allow(missing_docs)]
    pub error_msg: rosidl_runtime_rs::String,

}



impl Default for SetControlMode_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__srv__SetControlMode_Response__init(&mut msg as *mut _) {
        panic!("Call to move__srv__SetControlMode_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for SetControlMode_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetControlMode_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetControlMode_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetControlMode_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for SetControlMode_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for SetControlMode_Response where Self: Sized {
  const TYPE_NAME: &'static str = "move/srv/SetControlMode_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__srv__SetControlMode_Response() }
  }
}


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__srv__SetParkingMode_Request() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__srv__SetParkingMode_Request__init(msg: *mut SetParkingMode_Request) -> bool;
    fn move__srv__SetParkingMode_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<SetParkingMode_Request>, size: usize) -> bool;
    fn move__srv__SetParkingMode_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<SetParkingMode_Request>);
    fn move__srv__SetParkingMode_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<SetParkingMode_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<SetParkingMode_Request>) -> bool;
}

// Corresponds to move__srv__SetParkingMode_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetParkingMode_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub enable: bool,

}



impl Default for SetParkingMode_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__srv__SetParkingMode_Request__init(&mut msg as *mut _) {
        panic!("Call to move__srv__SetParkingMode_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for SetParkingMode_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetParkingMode_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetParkingMode_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetParkingMode_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for SetParkingMode_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for SetParkingMode_Request where Self: Sized {
  const TYPE_NAME: &'static str = "move/srv/SetParkingMode_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__srv__SetParkingMode_Request() }
  }
}


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__srv__SetParkingMode_Response() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__srv__SetParkingMode_Response__init(msg: *mut SetParkingMode_Response) -> bool;
    fn move__srv__SetParkingMode_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<SetParkingMode_Response>, size: usize) -> bool;
    fn move__srv__SetParkingMode_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<SetParkingMode_Response>);
    fn move__srv__SetParkingMode_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<SetParkingMode_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<SetParkingMode_Response>) -> bool;
}

// Corresponds to move__srv__SetParkingMode_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetParkingMode_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: u32,


    // This member is not documented.
    #[allow(missing_docs)]
    pub error_msg: rosidl_runtime_rs::String,

}



impl Default for SetParkingMode_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__srv__SetParkingMode_Response__init(&mut msg as *mut _) {
        panic!("Call to move__srv__SetParkingMode_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for SetParkingMode_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetParkingMode_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetParkingMode_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__srv__SetParkingMode_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for SetParkingMode_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for SetParkingMode_Response where Self: Sized {
  const TYPE_NAME: &'static str = "move/srv/SetParkingMode_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__srv__SetParkingMode_Response() }
  }
}






#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__move__srv__SetControlMode() -> *const std::ffi::c_void;
}

// Corresponds to move__srv__SetControlMode
#[allow(missing_docs, non_camel_case_types)]
pub struct SetControlMode;

impl rosidl_runtime_rs::Service for SetControlMode {
    type Request = SetControlMode_Request;
    type Response = SetControlMode_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__move__srv__SetControlMode() }
    }
}




#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__move__srv__SetParkingMode() -> *const std::ffi::c_void;
}

// Corresponds to move__srv__SetParkingMode
#[allow(missing_docs, non_camel_case_types)]
pub struct SetParkingMode;

impl rosidl_runtime_rs::Service for SetParkingMode {
    type Request = SetParkingMode_Request;
    type Response = SetParkingMode_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__move__srv__SetParkingMode() }
    }
}


