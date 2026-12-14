#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};



#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__Int_Request() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__Int_Request__init(msg: *mut Int_Request) -> bool;
    fn marvin_msgs__srv__Int_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<Int_Request>, size: usize) -> bool;
    fn marvin_msgs__srv__Int_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<Int_Request>);
    fn marvin_msgs__srv__Int_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<Int_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<Int_Request>) -> bool;
}

// Corresponds to marvin_msgs__srv__Int_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Int_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub data: i64,

}



impl Default for Int_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__Int_Request__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__Int_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for Int_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Int_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Int_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Int_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for Int_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for Int_Request where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/Int_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__Int_Request() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__Int_Response() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__Int_Response__init(msg: *mut Int_Response) -> bool;
    fn marvin_msgs__srv__Int_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<Int_Response>, size: usize) -> bool;
    fn marvin_msgs__srv__Int_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<Int_Response>);
    fn marvin_msgs__srv__Int_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<Int_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<Int_Response>) -> bool;
}

// Corresponds to marvin_msgs__srv__Int_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Int_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: i64,


    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: rosidl_runtime_rs::String,

}



impl Default for Int_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__Int_Response__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__Int_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for Int_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Int_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Int_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Int_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for Int_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for Int_Response where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/Int_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__Int_Response() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__JsonCommand_Request() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__JsonCommand_Request__init(msg: *mut JsonCommand_Request) -> bool;
    fn marvin_msgs__srv__JsonCommand_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<JsonCommand_Request>, size: usize) -> bool;
    fn marvin_msgs__srv__JsonCommand_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<JsonCommand_Request>);
    fn marvin_msgs__srv__JsonCommand_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<JsonCommand_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<JsonCommand_Request>) -> bool;
}

// Corresponds to marvin_msgs__srv__JsonCommand_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JsonCommand_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub command_json: rosidl_runtime_rs::String,

}



impl Default for JsonCommand_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__JsonCommand_Request__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__JsonCommand_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for JsonCommand_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__JsonCommand_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__JsonCommand_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__JsonCommand_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for JsonCommand_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for JsonCommand_Request where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/JsonCommand_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__JsonCommand_Request() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__JsonCommand_Response() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__JsonCommand_Response__init(msg: *mut JsonCommand_Response) -> bool;
    fn marvin_msgs__srv__JsonCommand_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<JsonCommand_Response>, size: usize) -> bool;
    fn marvin_msgs__srv__JsonCommand_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<JsonCommand_Response>);
    fn marvin_msgs__srv__JsonCommand_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<JsonCommand_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<JsonCommand_Response>) -> bool;
}

// Corresponds to marvin_msgs__srv__JsonCommand_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JsonCommand_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: rosidl_runtime_rs::String,


    // This member is not documented.
    #[allow(missing_docs)]
    pub result_json: rosidl_runtime_rs::String,

}



impl Default for JsonCommand_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__JsonCommand_Response__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__JsonCommand_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for JsonCommand_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__JsonCommand_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__JsonCommand_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__JsonCommand_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for JsonCommand_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for JsonCommand_Response where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/JsonCommand_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__JsonCommand_Response() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__GentoReplay_Request() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__GentoReplay_Request__init(msg: *mut GentoReplay_Request) -> bool;
    fn marvin_msgs__srv__GentoReplay_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<GentoReplay_Request>, size: usize) -> bool;
    fn marvin_msgs__srv__GentoReplay_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<GentoReplay_Request>);
    fn marvin_msgs__srv__GentoReplay_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<GentoReplay_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<GentoReplay_Request>) -> bool;
}

// Corresponds to marvin_msgs__srv__GentoReplay_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct GentoReplay_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub data: i64,


    // This member is not documented.
    #[allow(missing_docs)]
    pub name: rosidl_runtime_rs::String,

}



impl Default for GentoReplay_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__GentoReplay_Request__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__GentoReplay_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for GentoReplay_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GentoReplay_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GentoReplay_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GentoReplay_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for GentoReplay_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for GentoReplay_Request where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/GentoReplay_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__GentoReplay_Request() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__GentoReplay_Response() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__GentoReplay_Response__init(msg: *mut GentoReplay_Response) -> bool;
    fn marvin_msgs__srv__GentoReplay_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<GentoReplay_Response>, size: usize) -> bool;
    fn marvin_msgs__srv__GentoReplay_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<GentoReplay_Response>);
    fn marvin_msgs__srv__GentoReplay_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<GentoReplay_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<GentoReplay_Response>) -> bool;
}

// Corresponds to marvin_msgs__srv__GentoReplay_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct GentoReplay_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: i64,


    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: rosidl_runtime_rs::String,

}



impl Default for GentoReplay_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__GentoReplay_Response__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__GentoReplay_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for GentoReplay_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GentoReplay_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GentoReplay_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GentoReplay_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for GentoReplay_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for GentoReplay_Response where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/GentoReplay_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__GentoReplay_Response() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__Velratio_Request() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__Velratio_Request__init(msg: *mut Velratio_Request) -> bool;
    fn marvin_msgs__srv__Velratio_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<Velratio_Request>, size: usize) -> bool;
    fn marvin_msgs__srv__Velratio_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<Velratio_Request>);
    fn marvin_msgs__srv__Velratio_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<Velratio_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<Velratio_Request>) -> bool;
}

// Corresponds to marvin_msgs__srv__Velratio_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Velratio_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub vel: i64,


    // This member is not documented.
    #[allow(missing_docs)]
    pub acc: i64,

}



impl Default for Velratio_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__Velratio_Request__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__Velratio_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for Velratio_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Velratio_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Velratio_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Velratio_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for Velratio_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for Velratio_Request where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/Velratio_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__Velratio_Request() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__Velratio_Response() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__Velratio_Response__init(msg: *mut Velratio_Response) -> bool;
    fn marvin_msgs__srv__Velratio_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<Velratio_Response>, size: usize) -> bool;
    fn marvin_msgs__srv__Velratio_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<Velratio_Response>);
    fn marvin_msgs__srv__Velratio_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<Velratio_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<Velratio_Response>) -> bool;
}

// Corresponds to marvin_msgs__srv__Velratio_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Velratio_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: i64,


    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: rosidl_runtime_rs::String,

}



impl Default for Velratio_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__Velratio_Response__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__Velratio_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for Velratio_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Velratio_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Velratio_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__Velratio_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for Velratio_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for Velratio_Response where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/Velratio_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__Velratio_Response() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__MotorErrCode_Request() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__MotorErrCode_Request__init(msg: *mut MotorErrCode_Request) -> bool;
    fn marvin_msgs__srv__MotorErrCode_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MotorErrCode_Request>, size: usize) -> bool;
    fn marvin_msgs__srv__MotorErrCode_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MotorErrCode_Request>);
    fn marvin_msgs__srv__MotorErrCode_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MotorErrCode_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<MotorErrCode_Request>) -> bool;
}

// Corresponds to marvin_msgs__srv__MotorErrCode_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MotorErrCode_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub structure_needs_at_least_one_member: u8,

}



impl Default for MotorErrCode_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__MotorErrCode_Request__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__MotorErrCode_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MotorErrCode_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MotorErrCode_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MotorErrCode_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MotorErrCode_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MotorErrCode_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MotorErrCode_Request where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/MotorErrCode_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__MotorErrCode_Request() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__MotorErrCode_Response() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__MotorErrCode_Response__init(msg: *mut MotorErrCode_Response) -> bool;
    fn marvin_msgs__srv__MotorErrCode_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MotorErrCode_Response>, size: usize) -> bool;
    fn marvin_msgs__srv__MotorErrCode_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MotorErrCode_Response>);
    fn marvin_msgs__srv__MotorErrCode_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MotorErrCode_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<MotorErrCode_Response>) -> bool;
}

// Corresponds to marvin_msgs__srv__MotorErrCode_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MotorErrCode_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: rosidl_runtime_rs::Sequence<i16>,


    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: rosidl_runtime_rs::String,

}



impl Default for MotorErrCode_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__MotorErrCode_Response__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__MotorErrCode_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MotorErrCode_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MotorErrCode_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MotorErrCode_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MotorErrCode_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MotorErrCode_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MotorErrCode_Response where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/MotorErrCode_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__MotorErrCode_Response() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__GetRobotFaults_Request() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__GetRobotFaults_Request__init(msg: *mut GetRobotFaults_Request) -> bool;
    fn marvin_msgs__srv__GetRobotFaults_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<GetRobotFaults_Request>, size: usize) -> bool;
    fn marvin_msgs__srv__GetRobotFaults_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<GetRobotFaults_Request>);
    fn marvin_msgs__srv__GetRobotFaults_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<GetRobotFaults_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<GetRobotFaults_Request>) -> bool;
}

// Corresponds to marvin_msgs__srv__GetRobotFaults_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct GetRobotFaults_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub structure_needs_at_least_one_member: u8,

}



impl Default for GetRobotFaults_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__GetRobotFaults_Request__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__GetRobotFaults_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for GetRobotFaults_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GetRobotFaults_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GetRobotFaults_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GetRobotFaults_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for GetRobotFaults_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for GetRobotFaults_Request where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/GetRobotFaults_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__GetRobotFaults_Request() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__GetRobotFaults_Response() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__GetRobotFaults_Response__init(msg: *mut GetRobotFaults_Response) -> bool;
    fn marvin_msgs__srv__GetRobotFaults_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<GetRobotFaults_Response>, size: usize) -> bool;
    fn marvin_msgs__srv__GetRobotFaults_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<GetRobotFaults_Response>);
    fn marvin_msgs__srv__GetRobotFaults_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<GetRobotFaults_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<GetRobotFaults_Response>) -> bool;
}

// Corresponds to marvin_msgs__srv__GetRobotFaults_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct GetRobotFaults_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: i64,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: rosidl_runtime_rs::String,


    // This member is not documented.
    #[allow(missing_docs)]
    pub faults: rosidl_runtime_rs::Sequence<super::super::msg::rmw::RobotFault>,

}



impl Default for GetRobotFaults_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__GetRobotFaults_Response__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__GetRobotFaults_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for GetRobotFaults_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GetRobotFaults_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GetRobotFaults_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__GetRobotFaults_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for GetRobotFaults_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for GetRobotFaults_Response where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/GetRobotFaults_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__GetRobotFaults_Response() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__MoveJ_Request() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__MoveJ_Request__init(msg: *mut MoveJ_Request) -> bool;
    fn marvin_msgs__srv__MoveJ_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveJ_Request>, size: usize) -> bool;
    fn marvin_msgs__srv__MoveJ_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveJ_Request>);
    fn marvin_msgs__srv__MoveJ_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveJ_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveJ_Request>) -> bool;
}

// Corresponds to marvin_msgs__srv__MoveJ_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveJ_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub joint_values: [f64; 14],

}



impl Default for MoveJ_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__MoveJ_Request__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__MoveJ_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveJ_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MoveJ_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MoveJ_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MoveJ_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveJ_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveJ_Request where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/MoveJ_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__MoveJ_Request() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__MoveJ_Response() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__MoveJ_Response__init(msg: *mut MoveJ_Response) -> bool;
    fn marvin_msgs__srv__MoveJ_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveJ_Response>, size: usize) -> bool;
    fn marvin_msgs__srv__MoveJ_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveJ_Response>);
    fn marvin_msgs__srv__MoveJ_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveJ_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveJ_Response>) -> bool;
}

// Corresponds to marvin_msgs__srv__MoveJ_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveJ_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,

}



impl Default for MoveJ_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__MoveJ_Response__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__MoveJ_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveJ_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MoveJ_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MoveJ_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__MoveJ_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveJ_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveJ_Response where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/MoveJ_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__MoveJ_Response() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__VideoCapture_Request() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__VideoCapture_Request__init(msg: *mut VideoCapture_Request) -> bool;
    fn marvin_msgs__srv__VideoCapture_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<VideoCapture_Request>, size: usize) -> bool;
    fn marvin_msgs__srv__VideoCapture_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<VideoCapture_Request>);
    fn marvin_msgs__srv__VideoCapture_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<VideoCapture_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<VideoCapture_Request>) -> bool;
}

// Corresponds to marvin_msgs__srv__VideoCapture_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct VideoCapture_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub start_stop: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub save_dir: rosidl_runtime_rs::String,

}



impl Default for VideoCapture_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__VideoCapture_Request__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__VideoCapture_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for VideoCapture_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__VideoCapture_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__VideoCapture_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__VideoCapture_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for VideoCapture_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for VideoCapture_Request where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/VideoCapture_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__VideoCapture_Request() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__VideoCapture_Response() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__srv__VideoCapture_Response__init(msg: *mut VideoCapture_Response) -> bool;
    fn marvin_msgs__srv__VideoCapture_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<VideoCapture_Response>, size: usize) -> bool;
    fn marvin_msgs__srv__VideoCapture_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<VideoCapture_Response>);
    fn marvin_msgs__srv__VideoCapture_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<VideoCapture_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<VideoCapture_Response>) -> bool;
}

// Corresponds to marvin_msgs__srv__VideoCapture_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct VideoCapture_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: rosidl_runtime_rs::String,

}



impl Default for VideoCapture_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__srv__VideoCapture_Response__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__srv__VideoCapture_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for VideoCapture_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__VideoCapture_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__VideoCapture_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__srv__VideoCapture_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for VideoCapture_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for VideoCapture_Response where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/srv/VideoCapture_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__srv__VideoCapture_Response() }
  }
}






#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__Int() -> *const std::ffi::c_void;
}

// Corresponds to marvin_msgs__srv__Int
#[allow(missing_docs, non_camel_case_types)]
pub struct Int;

impl rosidl_runtime_rs::Service for Int {
    type Request = Int_Request;
    type Response = Int_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__Int() }
    }
}




#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__JsonCommand() -> *const std::ffi::c_void;
}

// Corresponds to marvin_msgs__srv__JsonCommand
#[allow(missing_docs, non_camel_case_types)]
pub struct JsonCommand;

impl rosidl_runtime_rs::Service for JsonCommand {
    type Request = JsonCommand_Request;
    type Response = JsonCommand_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__JsonCommand() }
    }
}




#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__GentoReplay() -> *const std::ffi::c_void;
}

// Corresponds to marvin_msgs__srv__GentoReplay
#[allow(missing_docs, non_camel_case_types)]
pub struct GentoReplay;

impl rosidl_runtime_rs::Service for GentoReplay {
    type Request = GentoReplay_Request;
    type Response = GentoReplay_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__GentoReplay() }
    }
}




#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__Velratio() -> *const std::ffi::c_void;
}

// Corresponds to marvin_msgs__srv__Velratio
#[allow(missing_docs, non_camel_case_types)]
pub struct Velratio;

impl rosidl_runtime_rs::Service for Velratio {
    type Request = Velratio_Request;
    type Response = Velratio_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__Velratio() }
    }
}




#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__MotorErrCode() -> *const std::ffi::c_void;
}

// Corresponds to marvin_msgs__srv__MotorErrCode
#[allow(missing_docs, non_camel_case_types)]
pub struct MotorErrCode;

impl rosidl_runtime_rs::Service for MotorErrCode {
    type Request = MotorErrCode_Request;
    type Response = MotorErrCode_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__MotorErrCode() }
    }
}




#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__GetRobotFaults() -> *const std::ffi::c_void;
}

// Corresponds to marvin_msgs__srv__GetRobotFaults
#[allow(missing_docs, non_camel_case_types)]
pub struct GetRobotFaults;

impl rosidl_runtime_rs::Service for GetRobotFaults {
    type Request = GetRobotFaults_Request;
    type Response = GetRobotFaults_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__GetRobotFaults() }
    }
}




#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__MoveJ() -> *const std::ffi::c_void;
}

// Corresponds to marvin_msgs__srv__MoveJ
#[allow(missing_docs, non_camel_case_types)]
pub struct MoveJ;

impl rosidl_runtime_rs::Service for MoveJ {
    type Request = MoveJ_Request;
    type Response = MoveJ_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__MoveJ() }
    }
}




#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__VideoCapture() -> *const std::ffi::c_void;
}

// Corresponds to marvin_msgs__srv__VideoCapture
#[allow(missing_docs, non_camel_case_types)]
pub struct VideoCapture;

impl rosidl_runtime_rs::Service for VideoCapture {
    type Request = VideoCapture_Request;
    type Response = VideoCapture_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__marvin_msgs__srv__VideoCapture() }
    }
}


