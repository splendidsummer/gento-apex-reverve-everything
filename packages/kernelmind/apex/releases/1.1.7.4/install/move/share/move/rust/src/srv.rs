#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};




// Corresponds to move__srv__SetControlMode_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetControlMode_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub mode: u8,

}



impl Default for SetControlMode_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::SetControlMode_Request::default())
  }
}

impl rosidl_runtime_rs::Message for SetControlMode_Request {
  type RmwMsg = super::srv::rmw::SetControlMode_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        mode: msg.mode,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      mode: msg.mode,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      mode: msg.mode,
    }
  }
}


// Corresponds to move__srv__SetControlMode_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetControlMode_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: u32,


    // This member is not documented.
    #[allow(missing_docs)]
    pub error_msg: std::string::String,

}



impl Default for SetControlMode_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::SetControlMode_Response::default())
  }
}

impl rosidl_runtime_rs::Message for SetControlMode_Response {
  type RmwMsg = super::srv::rmw::SetControlMode_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        error_code: msg.error_code,
        error_msg: msg.error_msg.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      error_code: msg.error_code,
        error_msg: msg.error_msg.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      error_code: msg.error_code,
      error_msg: msg.error_msg.to_string(),
    }
  }
}


// Corresponds to move__srv__SetParkingMode_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetParkingMode_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub enable: bool,

}



impl Default for SetParkingMode_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::SetParkingMode_Request::default())
  }
}

impl rosidl_runtime_rs::Message for SetParkingMode_Request {
  type RmwMsg = super::srv::rmw::SetParkingMode_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        enable: msg.enable,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      enable: msg.enable,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      enable: msg.enable,
    }
  }
}


// Corresponds to move__srv__SetParkingMode_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct SetParkingMode_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: u32,


    // This member is not documented.
    #[allow(missing_docs)]
    pub error_msg: std::string::String,

}



impl Default for SetParkingMode_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::SetParkingMode_Response::default())
  }
}

impl rosidl_runtime_rs::Message for SetParkingMode_Response {
  type RmwMsg = super::srv::rmw::SetParkingMode_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        error_code: msg.error_code,
        error_msg: msg.error_msg.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      error_code: msg.error_code,
        error_msg: msg.error_msg.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      error_code: msg.error_code,
      error_msg: msg.error_msg.to_string(),
    }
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


