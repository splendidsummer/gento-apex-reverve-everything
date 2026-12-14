#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};




// Corresponds to marvin_msgs__srv__Int_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Int_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub data: i64,

}



impl Default for Int_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::Int_Request::default())
  }
}

impl rosidl_runtime_rs::Message for Int_Request {
  type RmwMsg = super::srv::rmw::Int_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        data: msg.data,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      data: msg.data,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      data: msg.data,
    }
  }
}


// Corresponds to marvin_msgs__srv__Int_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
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
    pub message: std::string::String,

}



impl Default for Int_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::Int_Response::default())
  }
}

impl rosidl_runtime_rs::Message for Int_Response {
  type RmwMsg = super::srv::rmw::Int_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        error_code: msg.error_code,
        success: msg.success,
        message: msg.message.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      error_code: msg.error_code,
      success: msg.success,
        message: msg.message.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      error_code: msg.error_code,
      success: msg.success,
      message: msg.message.to_string(),
    }
  }
}


// Corresponds to marvin_msgs__srv__JsonCommand_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JsonCommand_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub command_json: std::string::String,

}



impl Default for JsonCommand_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::JsonCommand_Request::default())
  }
}

impl rosidl_runtime_rs::Message for JsonCommand_Request {
  type RmwMsg = super::srv::rmw::JsonCommand_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        command_json: msg.command_json.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        command_json: msg.command_json.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      command_json: msg.command_json.to_string(),
    }
  }
}


// Corresponds to marvin_msgs__srv__JsonCommand_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JsonCommand_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: std::string::String,


    // This member is not documented.
    #[allow(missing_docs)]
    pub result_json: std::string::String,

}



impl Default for JsonCommand_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::JsonCommand_Response::default())
  }
}

impl rosidl_runtime_rs::Message for JsonCommand_Response {
  type RmwMsg = super::srv::rmw::JsonCommand_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        success: msg.success,
        message: msg.message.as_str().into(),
        result_json: msg.result_json.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      success: msg.success,
        message: msg.message.as_str().into(),
        result_json: msg.result_json.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      success: msg.success,
      message: msg.message.to_string(),
      result_json: msg.result_json.to_string(),
    }
  }
}


// Corresponds to marvin_msgs__srv__GentoReplay_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct GentoReplay_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub data: i64,


    // This member is not documented.
    #[allow(missing_docs)]
    pub name: std::string::String,

}



impl Default for GentoReplay_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::GentoReplay_Request::default())
  }
}

impl rosidl_runtime_rs::Message for GentoReplay_Request {
  type RmwMsg = super::srv::rmw::GentoReplay_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        data: msg.data,
        name: msg.name.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      data: msg.data,
        name: msg.name.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      data: msg.data,
      name: msg.name.to_string(),
    }
  }
}


// Corresponds to marvin_msgs__srv__GentoReplay_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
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
    pub message: std::string::String,

}



impl Default for GentoReplay_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::GentoReplay_Response::default())
  }
}

impl rosidl_runtime_rs::Message for GentoReplay_Response {
  type RmwMsg = super::srv::rmw::GentoReplay_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        error_code: msg.error_code,
        success: msg.success,
        message: msg.message.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      error_code: msg.error_code,
      success: msg.success,
        message: msg.message.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      error_code: msg.error_code,
      success: msg.success,
      message: msg.message.to_string(),
    }
  }
}


// Corresponds to marvin_msgs__srv__Velratio_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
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
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::Velratio_Request::default())
  }
}

impl rosidl_runtime_rs::Message for Velratio_Request {
  type RmwMsg = super::srv::rmw::Velratio_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        vel: msg.vel,
        acc: msg.acc,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      vel: msg.vel,
      acc: msg.acc,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      vel: msg.vel,
      acc: msg.acc,
    }
  }
}


// Corresponds to marvin_msgs__srv__Velratio_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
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
    pub message: std::string::String,

}



impl Default for Velratio_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::Velratio_Response::default())
  }
}

impl rosidl_runtime_rs::Message for Velratio_Response {
  type RmwMsg = super::srv::rmw::Velratio_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        error_code: msg.error_code,
        success: msg.success,
        message: msg.message.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      error_code: msg.error_code,
      success: msg.success,
        message: msg.message.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      error_code: msg.error_code,
      success: msg.success,
      message: msg.message.to_string(),
    }
  }
}


// Corresponds to marvin_msgs__srv__MotorErrCode_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MotorErrCode_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub structure_needs_at_least_one_member: u8,

}



impl Default for MotorErrCode_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::MotorErrCode_Request::default())
  }
}

impl rosidl_runtime_rs::Message for MotorErrCode_Request {
  type RmwMsg = super::srv::rmw::MotorErrCode_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        structure_needs_at_least_one_member: msg.structure_needs_at_least_one_member,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      structure_needs_at_least_one_member: msg.structure_needs_at_least_one_member,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      structure_needs_at_least_one_member: msg.structure_needs_at_least_one_member,
    }
  }
}


// Corresponds to marvin_msgs__srv__MotorErrCode_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MotorErrCode_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub error_code: Vec<i16>,


    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: std::string::String,

}



impl Default for MotorErrCode_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::MotorErrCode_Response::default())
  }
}

impl rosidl_runtime_rs::Message for MotorErrCode_Response {
  type RmwMsg = super::srv::rmw::MotorErrCode_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        error_code: msg.error_code.into(),
        success: msg.success,
        message: msg.message.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        error_code: msg.error_code.as_slice().into(),
      success: msg.success,
        message: msg.message.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      error_code: msg.error_code
          .into_iter()
          .collect(),
      success: msg.success,
      message: msg.message.to_string(),
    }
  }
}


// Corresponds to marvin_msgs__srv__GetRobotFaults_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct GetRobotFaults_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub structure_needs_at_least_one_member: u8,

}



impl Default for GetRobotFaults_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::GetRobotFaults_Request::default())
  }
}

impl rosidl_runtime_rs::Message for GetRobotFaults_Request {
  type RmwMsg = super::srv::rmw::GetRobotFaults_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        structure_needs_at_least_one_member: msg.structure_needs_at_least_one_member,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      structure_needs_at_least_one_member: msg.structure_needs_at_least_one_member,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      structure_needs_at_least_one_member: msg.structure_needs_at_least_one_member,
    }
  }
}


// Corresponds to marvin_msgs__srv__GetRobotFaults_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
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
    pub message: std::string::String,


    // This member is not documented.
    #[allow(missing_docs)]
    pub faults: Vec<super::msg::RobotFault>,

}



impl Default for GetRobotFaults_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::GetRobotFaults_Response::default())
  }
}

impl rosidl_runtime_rs::Message for GetRobotFaults_Response {
  type RmwMsg = super::srv::rmw::GetRobotFaults_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        success: msg.success,
        error_code: msg.error_code,
        message: msg.message.as_str().into(),
        faults: msg.faults
          .into_iter()
          .map(|elem| super::msg::RobotFault::into_rmw_message(std::borrow::Cow::Owned(elem)).into_owned())
          .collect(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      success: msg.success,
      error_code: msg.error_code,
        message: msg.message.as_str().into(),
        faults: msg.faults
          .iter()
          .map(|elem| super::msg::RobotFault::into_rmw_message(std::borrow::Cow::Borrowed(elem)).into_owned())
          .collect(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      success: msg.success,
      error_code: msg.error_code,
      message: msg.message.to_string(),
      faults: msg.faults
          .into_iter()
          .map(super::msg::RobotFault::from_rmw_message)
          .collect(),
    }
  }
}


// Corresponds to marvin_msgs__srv__MoveJ_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveJ_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub joint_values: [f64; 14],

}



impl Default for MoveJ_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::MoveJ_Request::default())
  }
}

impl rosidl_runtime_rs::Message for MoveJ_Request {
  type RmwMsg = super::srv::rmw::MoveJ_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        joint_values: msg.joint_values,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        joint_values: msg.joint_values,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      joint_values: msg.joint_values,
    }
  }
}


// Corresponds to marvin_msgs__srv__MoveJ_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct MoveJ_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,

}



impl Default for MoveJ_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::MoveJ_Response::default())
  }
}

impl rosidl_runtime_rs::Message for MoveJ_Response {
  type RmwMsg = super::srv::rmw::MoveJ_Response;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        success: msg.success,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      success: msg.success,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      success: msg.success,
    }
  }
}


// Corresponds to marvin_msgs__srv__VideoCapture_Request

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct VideoCapture_Request {

    // This member is not documented.
    #[allow(missing_docs)]
    pub start_stop: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub save_dir: std::string::String,

}



impl Default for VideoCapture_Request {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::VideoCapture_Request::default())
  }
}

impl rosidl_runtime_rs::Message for VideoCapture_Request {
  type RmwMsg = super::srv::rmw::VideoCapture_Request;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        start_stop: msg.start_stop,
        save_dir: msg.save_dir.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
      start_stop: msg.start_stop,
        save_dir: msg.save_dir.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      start_stop: msg.start_stop,
      save_dir: msg.save_dir.to_string(),
    }
  }
}


// Corresponds to marvin_msgs__srv__VideoCapture_Response

// This struct is not documented.
#[allow(missing_docs)]

#[allow(non_camel_case_types)]
#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct VideoCapture_Response {

    // This member is not documented.
    #[allow(missing_docs)]
    pub success: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub message: std::string::String,

}



impl Default for VideoCapture_Response {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::srv::rmw::VideoCapture_Response::default())
  }
}

impl rosidl_runtime_rs::Message for VideoCapture_Response {
  type RmwMsg = super::srv::rmw::VideoCapture_Response;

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


