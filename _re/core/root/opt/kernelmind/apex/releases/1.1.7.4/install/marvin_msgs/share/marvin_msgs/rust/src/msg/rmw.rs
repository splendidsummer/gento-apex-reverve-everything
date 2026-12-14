#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__Jointcmd() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__Jointcmd__init(msg: *mut Jointcmd) -> bool;
    fn marvin_msgs__msg__Jointcmd__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<Jointcmd>, size: usize) -> bool;
    fn marvin_msgs__msg__Jointcmd__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<Jointcmd>);
    fn marvin_msgs__msg__Jointcmd__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<Jointcmd>, out_seq: *mut rosidl_runtime_rs::Sequence<Jointcmd>) -> bool;
}

// Corresponds to marvin_msgs__msg__Jointcmd
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Jointcmd {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 7],

}



impl Default for Jointcmd {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__Jointcmd__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__Jointcmd__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for Jointcmd {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__Jointcmd__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__Jointcmd__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__Jointcmd__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for Jointcmd {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for Jointcmd where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/Jointcmd";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__Jointcmd() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointcmdArm() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__JointcmdArm__init(msg: *mut JointcmdArm) -> bool;
    fn marvin_msgs__msg__JointcmdArm__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<JointcmdArm>, size: usize) -> bool;
    fn marvin_msgs__msg__JointcmdArm__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<JointcmdArm>);
    fn marvin_msgs__msg__JointcmdArm__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<JointcmdArm>, out_seq: *mut rosidl_runtime_rs::Sequence<JointcmdArm>) -> bool;
}

// Corresponds to marvin_msgs__msg__JointcmdArm
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointcmdArm {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 7],

}



impl Default for JointcmdArm {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__JointcmdArm__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__JointcmdArm__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for JointcmdArm {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdArm__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdArm__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdArm__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for JointcmdArm {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for JointcmdArm where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/JointcmdArm";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointcmdArm() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointcmdHead() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__JointcmdHead__init(msg: *mut JointcmdHead) -> bool;
    fn marvin_msgs__msg__JointcmdHead__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<JointcmdHead>, size: usize) -> bool;
    fn marvin_msgs__msg__JointcmdHead__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<JointcmdHead>);
    fn marvin_msgs__msg__JointcmdHead__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<JointcmdHead>, out_seq: *mut rosidl_runtime_rs::Sequence<JointcmdHead>) -> bool;
}

// Corresponds to marvin_msgs__msg__JointcmdHead
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointcmdHead {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 3],

}



impl Default for JointcmdHead {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__JointcmdHead__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__JointcmdHead__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for JointcmdHead {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdHead__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdHead__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdHead__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for JointcmdHead {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for JointcmdHead where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/JointcmdHead";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointcmdHead() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointcmdBody() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__JointcmdBody__init(msg: *mut JointcmdBody) -> bool;
    fn marvin_msgs__msg__JointcmdBody__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<JointcmdBody>, size: usize) -> bool;
    fn marvin_msgs__msg__JointcmdBody__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<JointcmdBody>);
    fn marvin_msgs__msg__JointcmdBody__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<JointcmdBody>, out_seq: *mut rosidl_runtime_rs::Sequence<JointcmdBody>) -> bool;
}

// Corresponds to marvin_msgs__msg__JointcmdBody
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointcmdBody {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 6],

}



impl Default for JointcmdBody {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__JointcmdBody__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__JointcmdBody__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for JointcmdBody {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdBody__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdBody__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdBody__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for JointcmdBody {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for JointcmdBody where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/JointcmdBody";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointcmdBody() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointcmdLift() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__JointcmdLift__init(msg: *mut JointcmdLift) -> bool;
    fn marvin_msgs__msg__JointcmdLift__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<JointcmdLift>, size: usize) -> bool;
    fn marvin_msgs__msg__JointcmdLift__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<JointcmdLift>);
    fn marvin_msgs__msg__JointcmdLift__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<JointcmdLift>, out_seq: *mut rosidl_runtime_rs::Sequence<JointcmdLift>) -> bool;
}

// Corresponds to marvin_msgs__msg__JointcmdLift
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointcmdLift {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 2],

}



impl Default for JointcmdLift {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__JointcmdLift__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__JointcmdLift__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for JointcmdLift {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdLift__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdLift__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointcmdLift__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for JointcmdLift {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for JointcmdLift where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/JointcmdLift";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointcmdLift() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__Jointfeedback() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__Jointfeedback__init(msg: *mut Jointfeedback) -> bool;
    fn marvin_msgs__msg__Jointfeedback__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<Jointfeedback>, size: usize) -> bool;
    fn marvin_msgs__msg__Jointfeedback__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<Jointfeedback>);
    fn marvin_msgs__msg__Jointfeedback__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<Jointfeedback>, out_seq: *mut rosidl_runtime_rs::Sequence<Jointfeedback>) -> bool;
}

// Corresponds to marvin_msgs__msg__Jointfeedback
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Jointfeedback {
    /// order L1,L2,L3,L4,L5,L6,L7,R1,R2,R3,R4,R5,R6,R7
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub arm_positions: [f64; 14],


    // This member is not documented.
    #[allow(missing_docs)]
    pub arm_velocities: [f64; 14],


    // This member is not documented.
    #[allow(missing_docs)]
    pub arm_efforts: [f64; 14],


    // This member is not documented.
    #[allow(missing_docs)]
    pub body_positions: [f64; 6],


    // This member is not documented.
    #[allow(missing_docs)]
    pub body_velocities: [f64; 6],


    // This member is not documented.
    #[allow(missing_docs)]
    pub body_efforts: [f64; 6],


    // This member is not documented.
    #[allow(missing_docs)]
    pub head_positions: [f64; 3],


    // This member is not documented.
    #[allow(missing_docs)]
    pub head_velocities: [f64; 3],


    // This member is not documented.
    #[allow(missing_docs)]
    pub head_efforts: [f64; 3],

}



impl Default for Jointfeedback {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__Jointfeedback__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__Jointfeedback__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for Jointfeedback {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__Jointfeedback__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__Jointfeedback__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__Jointfeedback__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for Jointfeedback {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for Jointfeedback where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/Jointfeedback";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__Jointfeedback() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointTemperatures() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__JointTemperatures__init(msg: *mut JointTemperatures) -> bool;
    fn marvin_msgs__msg__JointTemperatures__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<JointTemperatures>, size: usize) -> bool;
    fn marvin_msgs__msg__JointTemperatures__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<JointTemperatures>);
    fn marvin_msgs__msg__JointTemperatures__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<JointTemperatures>, out_seq: *mut rosidl_runtime_rs::Sequence<JointTemperatures>) -> bool;
}

// Corresponds to marvin_msgs__msg__JointTemperatures
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointTemperatures {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub name: rosidl_runtime_rs::Sequence<rosidl_runtime_rs::String>,

    /// SDK motor temperature values, copied without scaling; one per name.
    pub temperature: rosidl_runtime_rs::Sequence<i8>,

}



impl Default for JointTemperatures {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__JointTemperatures__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__JointTemperatures__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for JointTemperatures {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointTemperatures__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointTemperatures__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__JointTemperatures__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for JointTemperatures {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for JointTemperatures where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/JointTemperatures";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__JointTemperatures() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__RobotInfo() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__RobotInfo__init(msg: *mut RobotInfo) -> bool;
    fn marvin_msgs__msg__RobotInfo__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<RobotInfo>, size: usize) -> bool;
    fn marvin_msgs__msg__RobotInfo__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<RobotInfo>);
    fn marvin_msgs__msg__RobotInfo__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<RobotInfo>, out_seq: *mut rosidl_runtime_rs::Sequence<RobotInfo>) -> bool;
}

// Corresponds to marvin_msgs__msg__RobotInfo
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct RobotInfo {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub robot_type: rosidl_runtime_rs::String,


    // This member is not documented.
    #[allow(missing_docs)]
    pub controller_version: i32,


    // This member is not documented.
    #[allow(missing_docs)]
    pub controller_version_text: rosidl_runtime_rs::String,

}



impl Default for RobotInfo {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__RobotInfo__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__RobotInfo__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for RobotInfo {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__RobotInfo__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__RobotInfo__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__RobotInfo__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for RobotInfo {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for RobotInfo where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/RobotInfo";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__RobotInfo() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__RobotFault() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__RobotFault__init(msg: *mut RobotFault) -> bool;
    fn marvin_msgs__msg__RobotFault__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<RobotFault>, size: usize) -> bool;
    fn marvin_msgs__msg__RobotFault__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<RobotFault>);
    fn marvin_msgs__msg__RobotFault__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<RobotFault>, out_seq: *mut rosidl_runtime_rs::Sequence<RobotFault>) -> bool;
}

// Corresponds to marvin_msgs__msg__RobotFault
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct RobotFault {

    // This member is not documented.
    #[allow(missing_docs)]
    pub component: rosidl_runtime_rs::String,


    // This member is not documented.
    #[allow(missing_docs)]
    pub current_state: u16,


    // This member is not documented.
    #[allow(missing_docs)]
    pub commanded_state: u16,


    // This member is not documented.
    #[allow(missing_docs)]
    pub state_error_code: u32,


    // This member is not documented.
    #[allow(missing_docs)]
    pub servo_error_codes: rosidl_runtime_rs::Sequence<u32>,


    // This member is not documented.
    #[allow(missing_docs)]
    pub has_fault: bool,

}



impl Default for RobotFault {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__RobotFault__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__RobotFault__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for RobotFault {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__RobotFault__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__RobotFault__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__RobotFault__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for RobotFault {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for RobotFault where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/RobotFault";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__RobotFault() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__Collimarker() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__Collimarker__init(msg: *mut Collimarker) -> bool;
    fn marvin_msgs__msg__Collimarker__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<Collimarker>, size: usize) -> bool;
    fn marvin_msgs__msg__Collimarker__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<Collimarker>);
    fn marvin_msgs__msg__Collimarker__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<Collimarker>, out_seq: *mut rosidl_runtime_rs::Sequence<Collimarker>) -> bool;
}

// Corresponds to marvin_msgs__msg__Collimarker
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Collimarker {

    // This member is not documented.
    #[allow(missing_docs)]
    pub vectors: rosidl_runtime_rs::Sequence<geometry_msgs::msg::rmw::Vector3>,

}



impl Default for Collimarker {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__Collimarker__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__Collimarker__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for Collimarker {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__Collimarker__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__Collimarker__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__Collimarker__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for Collimarker {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for Collimarker where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/Collimarker";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__Collimarker() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__VrController() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__VrController__init(msg: *mut VrController) -> bool;
    fn marvin_msgs__msg__VrController__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<VrController>, size: usize) -> bool;
    fn marvin_msgs__msg__VrController__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<VrController>);
    fn marvin_msgs__msg__VrController__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<VrController>, out_seq: *mut rosidl_runtime_rs::Sequence<VrController>) -> bool;
}

// Corresponds to marvin_msgs__msg__VrController
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct VrController {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_hand_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_hand_pose: geometry_msgs::msg::rmw::Pose,

    /// trigger,joy_x,joy_y
    pub left_con_axes: rosidl_runtime_rs::Sequence<f32>,

    /// sqz,A,B
    pub left_con_buttons: rosidl_runtime_rs::Sequence<i32>,

    /// trigger,joy_x,joy_y
    pub right_con_axes: rosidl_runtime_rs::Sequence<f32>,

    /// sqz,A,B
    pub right_con_buttons: rosidl_runtime_rs::Sequence<i32>,

}



impl Default for VrController {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__VrController__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__VrController__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for VrController {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__VrController__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__VrController__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__VrController__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for VrController {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for VrController where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/VrController";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__VrController() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__IKRequest() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__IKRequest__init(msg: *mut IKRequest) -> bool;
    fn marvin_msgs__msg__IKRequest__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<IKRequest>, size: usize) -> bool;
    fn marvin_msgs__msg__IKRequest__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<IKRequest>);
    fn marvin_msgs__msg__IKRequest__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<IKRequest>, out_seq: *mut rosidl_runtime_rs::Sequence<IKRequest>) -> bool;
}

// Corresponds to marvin_msgs__msg__IKRequest
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct IKRequest {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_hand_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_hand_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_elbow_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_elbow_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub torso_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub head_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub pelvis_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_foot_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_foot_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_knee_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_knee_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub available: [bool; 11],


    // This member is not documented.
    #[allow(missing_docs)]
    pub joint_state: sensor_msgs::msg::rmw::JointState,

}



impl Default for IKRequest {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__IKRequest__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__IKRequest__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for IKRequest {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__IKRequest__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__IKRequest__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__IKRequest__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for IKRequest {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for IKRequest where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/IKRequest";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__IKRequest() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__IKResult() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__IKResult__init(msg: *mut IKResult) -> bool;
    fn marvin_msgs__msg__IKResult__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<IKResult>, size: usize) -> bool;
    fn marvin_msgs__msg__IKResult__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<IKResult>);
    fn marvin_msgs__msg__IKResult__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<IKResult>, out_seq: *mut rosidl_runtime_rs::Sequence<IKResult>) -> bool;
}

// Corresponds to marvin_msgs__msg__IKResult
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct IKResult {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub available: [bool; 11],


    // This member is not documented.
    #[allow(missing_docs)]
    pub joint_state: sensor_msgs::msg::rmw::JointState,

}



impl Default for IKResult {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__IKResult__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__IKResult__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for IKResult {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__IKResult__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__IKResult__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__IKResult__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for IKResult {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for IKResult where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/IKResult";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__IKResult() }
  }
}


#[link(name = "marvin_msgs__rosidl_typesupport_c")]
extern "C" {
    fn rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__VrBody() -> *const std::ffi::c_void;
}

#[link(name = "marvin_msgs__rosidl_generator_c")]
extern "C" {
    fn marvin_msgs__msg__VrBody__init(msg: *mut VrBody) -> bool;
    fn marvin_msgs__msg__VrBody__Sequence__init(seq: *mut rosidl_runtime_rs::Sequence<VrBody>, size: usize) -> bool;
    fn marvin_msgs__msg__VrBody__Sequence__fini(seq: *mut rosidl_runtime_rs::Sequence<VrBody>);
    fn marvin_msgs__msg__VrBody__Sequence__copy(in_seq: &rosidl_runtime_rs::Sequence<VrBody>, out_seq: *mut rosidl_runtime_rs::Sequence<VrBody>) -> bool;
}

// Corresponds to marvin_msgs__msg__VrBody
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]


// This struct is not documented.
#[allow(missing_docs)]

#[repr(C)]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct VrBody {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::rmw::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_elbow_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_elbow_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub torso_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub head_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub pelvis_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_foot_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_foot_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_knee_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_knee_pose: geometry_msgs::msg::rmw::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub available: [bool; 9],

}



impl Default for VrBody {
  fn default() -> Self {
    unsafe {
      let mut msg = std::mem::zeroed();
      if !marvin_msgs__msg__VrBody__init(&mut msg as *mut _) {
        panic!("Call to marvin_msgs__msg__VrBody__init() failed");
      }
      msg
    }
  }
}

impl rosidl_runtime_rs::SequenceAlloc for VrBody {
  fn sequence_init(seq: &mut rosidl_runtime_rs::Sequence<Self>, size: usize) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__VrBody__Sequence__init(seq as *mut _, size) }
  }
  fn sequence_fini(seq: &mut rosidl_runtime_rs::Sequence<Self>) {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__VrBody__Sequence__fini(seq as *mut _) }
  }
  fn sequence_copy(in_seq: &rosidl_runtime_rs::Sequence<Self>, out_seq: &mut rosidl_runtime_rs::Sequence<Self>) -> bool {
    // SAFETY: This is safe since the pointer is guaranteed to be valid/initialized.
    unsafe { marvin_msgs__msg__VrBody__Sequence__copy(in_seq, out_seq as *mut _) }
  }
}

impl rosidl_runtime_rs::Message for VrBody {
  type RmwMsg = Self;
  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> { msg_cow }
  fn from_rmw_message(msg: Self::RmwMsg) -> Self { msg }
}

impl rosidl_runtime_rs::RmwMessage for VrBody where Self: Sized {
  const TYPE_NAME: &'static str = "marvin_msgs/msg/VrBody";
  fn get_type_support() -> *const std::ffi::c_void {
    // SAFETY: No preconditions for this function.
    unsafe { rosidl_typesupport_c__get_message_type_support_handle__marvin_msgs__msg__VrBody() }
  }
}


