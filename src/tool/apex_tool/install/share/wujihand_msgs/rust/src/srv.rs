#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};




// Corresponds to wujihand_msgs__srv__SetEnabled_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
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
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::SetEnabled_Request::default())
  }
}

impl rosidl_runtime_rs::Message for SetEnabled_Request {
  type RmwMsg = super::srv::rmw::SetEnabled_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        finger_id: msg.finger_id,
        joint_id: msg.joint_id,
        enabled: msg.enabled,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      finger_id: msg.finger_id,
      joint_id: msg.joint_id,
      enabled: msg.enabled,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      finger_id: msg.finger_id,
      joint_id: msg.joint_id,
      enabled: msg.enabled,
    }
  }
}


// Corresponds to wujihand_msgs__srv__SetEnabled_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetEnabled_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: std::string::String,

}



impl Default for SetEnabled_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::SetEnabled_Response::default())
  }
}

impl rosidl_runtime_rs::Message for SetEnabled_Response {
  type RmwMsg = super::srv::rmw::SetEnabled_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        success: msg.success,
        message: msg.message.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      success: msg.success,
        message: msg.message.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      success: msg.success,
      message: msg.message.to_string(),
    }
  }
}


// Corresponds to wujihand_msgs__srv__ResetError_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct ResetError_Request {
    /// 0-4 (thumb, index, middle, ring, little), 255 for all fingers
    pub finger_id: u8,

    /// 0-3 (mcp_abd, mcp_flex, pip, dip), 255 for all joints
    pub joint_id: u8,

}



impl Default for ResetError_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::ResetError_Request::default())
  }
}

impl rosidl_runtime_rs::Message for ResetError_Request {
  type RmwMsg = super::srv::rmw::ResetError_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        finger_id: msg.finger_id,
        joint_id: msg.joint_id,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      finger_id: msg.finger_id,
      joint_id: msg.joint_id,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      finger_id: msg.finger_id,
      joint_id: msg.joint_id,
    }
  }
}


// Corresponds to wujihand_msgs__srv__ResetError_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct ResetError_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: std::string::String,

}



impl Default for ResetError_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::ResetError_Response::default())
  }
}

impl rosidl_runtime_rs::Message for ResetError_Response {
  type RmwMsg = super::srv::rmw::ResetError_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        success: msg.success,
        message: msg.message.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      success: msg.success,
        message: msg.message.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      success: msg.success,
      message: msg.message.to_string(),
    }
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


