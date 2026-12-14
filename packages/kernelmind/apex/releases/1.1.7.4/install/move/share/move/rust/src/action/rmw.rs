
#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_Goal() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__action__MoveRelative_Goal__init(msg: *mut MoveRelative_Goal) -> bool;
    fn move__action__MoveRelative_Goal__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_Goal>, size: usize) -> bool;
    fn move__action__MoveRelative_Goal__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_Goal>);
    fn move__action__MoveRelative_Goal__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveRelative_Goal>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_Goal>) -> bool;
}

// Corresponds to move__action__MoveRelative_Goal
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveRelative_Goal {

    // This member is not documented.
    #[allow(missing_docs)]
    pub relative_pose: geometry_msgs::msg::rmw::Pose,

}



impl Default for MoveRelative_Goal {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__action__MoveRelative_Goal__init(&mut msg as *mut _) {
        panic!("Call to move__action__MoveRelative_Goal__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveRelative_Goal {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_Goal__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_Goal__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_Goal__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveRelative_Goal {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveRelative_Goal where Self: Sized {
  const TYPE_NAME: &'static str = "move/action/MoveRelative_Goal";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_Goal() }
  }
}


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_Result() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__action__MoveRelative_Result__init(msg: *mut MoveRelative_Result) -> bool;
    fn move__action__MoveRelative_Result__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_Result>, size: usize) -> bool;
    fn move__action__MoveRelative_Result__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_Result>);
    fn move__action__MoveRelative_Result__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveRelative_Result>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_Result>) -> bool;
}

// Corresponds to move__action__MoveRelative_Result
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveRelative_Result {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: u32,


    // This member is not documented.
    #[allow(missing_docs)]
    pub error_msg: rosidl_runtime_rs::String,

}



impl Default for MoveRelative_Result {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__action__MoveRelative_Result__init(&mut msg as *mut _) {
        panic!("Call to move__action__MoveRelative_Result__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveRelative_Result {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_Result__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_Result__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_Result__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveRelative_Result {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveRelative_Result where Self: Sized {
  const TYPE_NAME: &'static str = "move/action/MoveRelative_Result";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_Result() }
  }
}


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_Feedback() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__action__MoveRelative_Feedback__init(msg: *mut MoveRelative_Feedback) -> bool;
    fn move__action__MoveRelative_Feedback__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_Feedback>, size: usize) -> bool;
    fn move__action__MoveRelative_Feedback__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_Feedback>);
    fn move__action__MoveRelative_Feedback__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveRelative_Feedback>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_Feedback>) -> bool;
}

// Corresponds to move__action__MoveRelative_Feedback
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveRelative_Feedback {

    // This member is not documented.
    #[allow(missing_docs)]
    pub progress: f64,

}



impl Default for MoveRelative_Feedback {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__action__MoveRelative_Feedback__init(&mut msg as *mut _) {
        panic!("Call to move__action__MoveRelative_Feedback__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveRelative_Feedback {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_Feedback__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_Feedback__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_Feedback__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveRelative_Feedback {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveRelative_Feedback where Self: Sized {
  const TYPE_NAME: &'static str = "move/action/MoveRelative_Feedback";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_Feedback() }
  }
}


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_FeedbackMessage() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__action__MoveRelative_FeedbackMessage__init(msg: *mut MoveRelative_FeedbackMessage) -> bool;
    fn move__action__MoveRelative_FeedbackMessage__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_FeedbackMessage>, size: usize) -> bool;
    fn move__action__MoveRelative_FeedbackMessage__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_FeedbackMessage>);
    fn move__action__MoveRelative_FeedbackMessage__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveRelative_FeedbackMessage>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_FeedbackMessage>) -> bool;
}

// Corresponds to move__action__MoveRelative_FeedbackMessage
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveRelative_FeedbackMessage {

    // This member is not documented.
    #[allow(missing_docs)]
    pub goal_id: unique_identifier_msgs::msg::rmw::UUID,


    // This member is not documented.
    #[allow(missing_docs)]
    pub feedback: super::super::action::rmw::MoveRelative_Feedback,

}



impl Default for MoveRelative_FeedbackMessage {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__action__MoveRelative_FeedbackMessage__init(&mut msg as *mut _) {
        panic!("Call to move__action__MoveRelative_FeedbackMessage__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveRelative_FeedbackMessage {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_FeedbackMessage__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_FeedbackMessage__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_FeedbackMessage__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveRelative_FeedbackMessage {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveRelative_FeedbackMessage where Self: Sized {
  const TYPE_NAME: &'static str = "move/action/MoveRelative_FeedbackMessage";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_FeedbackMessage() }
  }
}




#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_SendGoal_Request() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__action__MoveRelative_SendGoal_Request__init(msg: *mut MoveRelative_SendGoal_Request) -> bool;
    fn move__action__MoveRelative_SendGoal_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_SendGoal_Request>, size: usize) -> bool;
    fn move__action__MoveRelative_SendGoal_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_SendGoal_Request>);
    fn move__action__MoveRelative_SendGoal_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveRelative_SendGoal_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_SendGoal_Request>) -> bool;
}

// Corresponds to move__action__MoveRelative_SendGoal_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveRelative_SendGoal_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub goal_id: unique_identifier_msgs::msg::rmw::UUID,


    // This member is not documented.
    #[allow(missing_docs)]
    pub goal: super::super::action::rmw::MoveRelative_Goal,

}



impl Default for MoveRelative_SendGoal_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__action__MoveRelative_SendGoal_Request__init(&mut msg as *mut _) {
        panic!("Call to move__action__MoveRelative_SendGoal_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveRelative_SendGoal_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_SendGoal_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_SendGoal_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_SendGoal_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveRelative_SendGoal_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveRelative_SendGoal_Request where Self: Sized {
  const TYPE_NAME: &'static str = "move/action/MoveRelative_SendGoal_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_SendGoal_Request() }
  }
}


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_SendGoal_Response() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__action__MoveRelative_SendGoal_Response__init(msg: *mut MoveRelative_SendGoal_Response) -> bool;
    fn move__action__MoveRelative_SendGoal_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_SendGoal_Response>, size: usize) -> bool;
    fn move__action__MoveRelative_SendGoal_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_SendGoal_Response>);
    fn move__action__MoveRelative_SendGoal_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveRelative_SendGoal_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_SendGoal_Response>) -> bool;
}

// Corresponds to move__action__MoveRelative_SendGoal_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveRelative_SendGoal_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub accepted: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub stamp: builtin_interfaces::msg::rmw::Time,

}



impl Default for MoveRelative_SendGoal_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__action__MoveRelative_SendGoal_Response__init(&mut msg as *mut _) {
        panic!("Call to move__action__MoveRelative_SendGoal_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveRelative_SendGoal_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_SendGoal_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_SendGoal_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_SendGoal_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveRelative_SendGoal_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveRelative_SendGoal_Response where Self: Sized {
  const TYPE_NAME: &'static str = "move/action/MoveRelative_SendGoal_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_SendGoal_Response() }
  }
}


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_GetResult_Request() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__action__MoveRelative_GetResult_Request__init(msg: *mut MoveRelative_GetResult_Request) -> bool;
    fn move__action__MoveRelative_GetResult_Request__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_GetResult_Request>, size: usize) -> bool;
    fn move__action__MoveRelative_GetResult_Request__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_GetResult_Request>);
    fn move__action__MoveRelative_GetResult_Request__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveRelative_GetResult_Request>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_GetResult_Request>) -> bool;
}

// Corresponds to move__action__MoveRelative_GetResult_Request
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveRelative_GetResult_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub goal_id: unique_identifier_msgs::msg::rmw::UUID,

}



impl Default for MoveRelative_GetResult_Request {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__action__MoveRelative_GetResult_Request__init(&mut msg as *mut _) {
        panic!("Call to move__action__MoveRelative_GetResult_Request__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveRelative_GetResult_Request {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_GetResult_Request__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_GetResult_Request__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_GetResult_Request__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveRelative_GetResult_Request {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveRelative_GetResult_Request where Self: Sized {
  const TYPE_NAME: &'static str = "move/action/MoveRelative_GetResult_Request";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_GetResult_Request() }
  }
}


#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_GetResult_Response() -> *const std::ffi::c_void;
}

#[link(name = "move__rosidl_generator_c")]
extern "C" {
    fn move__action__MoveRelative_GetResult_Response__init(msg: *mut MoveRelative_GetResult_Response) -> bool;
    fn move__action__MoveRelative_GetResult_Response__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_GetResult_Response>, size: usize) -> bool;
    fn move__action__MoveRelative_GetResult_Response__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_GetResult_Response>);
    fn move__action__MoveRelative_GetResult_Response__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<MoveRelative_GetResult_Response>, out_seq: *mut rosidl_runtime_rs::Sequence<MoveRelative_GetResult_Response>) -> bool;
}

// Corresponds to move__action__MoveRelative_GetResult_Response
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveRelative_GetResult_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub status: i8,


    // This member is not documented.
    #[allow(missing_docs)]
    pub result: super::super::action::rmw::MoveRelative_Result,

}



impl Default for MoveRelative_GetResult_Response {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !move__action__MoveRelative_GetResult_Response__init(&mut msg as *mut _) {
        panic!("Call to move__action__MoveRelative_GetResult_Response__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for MoveRelative_GetResult_Response {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_GetResult_Response__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_GetResult_Response__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { move__action__MoveRelative_GetResult_Response__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for MoveRelative_GetResult_Response {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for MoveRelative_GetResult_Response where Self: Sized {
  const TYPE_NAME: &'static str = "move/action/MoveRelative_GetResult_Response";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__move__action__MoveRelative_GetResult_Response() }
  }
}






#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__move__action__MoveRelative_SendGoal() -> *const std::ffi::c_void;
}

// Corresponds to move__action__MoveRelative_SendGoal
#[allow(missing_docs, non_camel_case_types)]
pub struct MoveRelative_SendGoal;

impl rosidl_runtime_rs::Service for MoveRelative_SendGoal {
    type Request = MoveRelative_SendGoal_Request;
    type Response = MoveRelative_SendGoal_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__move__action__MoveRelative_SendGoal() }
    }
}




#[link(name = "move__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_service_type_support_handle__move__action__MoveRelative_GetResult() -> *const std::ffi::c_void;
}

// Corresponds to move__action__MoveRelative_GetResult
#[allow(missing_docs, non_camel_case_types)]
pub struct MoveRelative_GetResult;

impl rosidl_runtime_rs::Service for MoveRelative_GetResult {
    type Request = MoveRelative_GetResult_Request;
    type Response = MoveRelative_GetResult_Response;

    fn get_type_support() -> *const std::ffi::c_void {
        // SAFETY: No preconditions for this function.
        unsafe { rosidl_typesupport_c__get_service_type_support_handle__move__action__MoveRelative_GetResult() }
    }
}


