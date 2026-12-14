#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};



// Corresponds to marvin_msgs__msg__Jointcmd

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Jointcmd {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 7],

}



impl Default for Jointcmd {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::Jointcmd::default())
  }
}

impl rosidl_runtime_rs::Message for Jointcmd {
  type RmwMsg = super::msg::rmw::Jointcmd;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        positions: msg.positions,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        positions: msg.positions,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      positions: msg.positions,
    }
  }
}


// Corresponds to marvin_msgs__msg__JointcmdArm

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointcmdArm {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 7],

}



impl Default for JointcmdArm {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::JointcmdArm::default())
  }
}

impl rosidl_runtime_rs::Message for JointcmdArm {
  type RmwMsg = super::msg::rmw::JointcmdArm;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        positions: msg.positions,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        positions: msg.positions,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      positions: msg.positions,
    }
  }
}


// Corresponds to marvin_msgs__msg__JointcmdHead

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointcmdHead {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 3],

}



impl Default for JointcmdHead {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::JointcmdHead::default())
  }
}

impl rosidl_runtime_rs::Message for JointcmdHead {
  type RmwMsg = super::msg::rmw::JointcmdHead;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        positions: msg.positions,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        positions: msg.positions,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      positions: msg.positions,
    }
  }
}


// Corresponds to marvin_msgs__msg__JointcmdBody

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointcmdBody {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 6],

}



impl Default for JointcmdBody {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::JointcmdBody::default())
  }
}

impl rosidl_runtime_rs::Message for JointcmdBody {
  type RmwMsg = super::msg::rmw::JointcmdBody;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        positions: msg.positions,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        positions: msg.positions,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      positions: msg.positions,
    }
  }
}


// Corresponds to marvin_msgs__msg__JointcmdLift

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointcmdLift {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub positions: [f64; 2],

}



impl Default for JointcmdLift {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::JointcmdLift::default())
  }
}

impl rosidl_runtime_rs::Message for JointcmdLift {
  type RmwMsg = super::msg::rmw::JointcmdLift;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        positions: msg.positions,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        positions: msg.positions,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      positions: msg.positions,
    }
  }
}


// Corresponds to marvin_msgs__msg__Jointfeedback

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Jointfeedback {
    /// order L1,L2,L3,L4,L5,L6,L7,R1,R2,R3,R4,R5,R6,R7
    pub header: std_msgs::msg::Header,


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
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::Jointfeedback::default())
  }
}

impl rosidl_runtime_rs::Message for Jointfeedback {
  type RmwMsg = super::msg::rmw::Jointfeedback;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        arm_positions: msg.arm_positions,
        arm_velocities: msg.arm_velocities,
        arm_efforts: msg.arm_efforts,
        body_positions: msg.body_positions,
        body_velocities: msg.body_velocities,
        body_efforts: msg.body_efforts,
        head_positions: msg.head_positions,
        head_velocities: msg.head_velocities,
        head_efforts: msg.head_efforts,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        arm_positions: msg.arm_positions,
        arm_velocities: msg.arm_velocities,
        arm_efforts: msg.arm_efforts,
        body_positions: msg.body_positions,
        body_velocities: msg.body_velocities,
        body_efforts: msg.body_efforts,
        head_positions: msg.head_positions,
        head_velocities: msg.head_velocities,
        head_efforts: msg.head_efforts,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      arm_positions: msg.arm_positions,
      arm_velocities: msg.arm_velocities,
      arm_efforts: msg.arm_efforts,
      body_positions: msg.body_positions,
      body_velocities: msg.body_velocities,
      body_efforts: msg.body_efforts,
      head_positions: msg.head_positions,
      head_velocities: msg.head_velocities,
      head_efforts: msg.head_efforts,
    }
  }
}


// Corresponds to marvin_msgs__msg__JointTemperatures

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct JointTemperatures {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub name: Vec<std::string::String>,

    /// SDK motor temperature values, copied without scaling; one per name.
    pub temperature: Vec<i8>,

}



impl Default for JointTemperatures {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::JointTemperatures::default())
  }
}

impl rosidl_runtime_rs::Message for JointTemperatures {
  type RmwMsg = super::msg::rmw::JointTemperatures;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        name: msg.name
          .into_iter()
          .map(|elem| elem.as_str().into())
          .collect(),
        temperature: msg.temperature.into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        name: msg.name
          .iter()
          .map(|elem| elem.as_str().into())
          .collect(),
        temperature: msg.temperature.as_slice().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      name: msg.name
          .into_iter()
          .map(|elem| elem.to_string())
          .collect(),
      temperature: msg.temperature
          .into_iter()
          .collect(),
    }
  }
}


// Corresponds to marvin_msgs__msg__RobotInfo

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct RobotInfo {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub robot_type: std::string::String,


    // This member is not documented.
    #[allow(missing_docs)]
    pub controller_version: i32,


    // This member is not documented.
    #[allow(missing_docs)]
    pub controller_version_text: std::string::String,

}



impl Default for RobotInfo {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::RobotInfo::default())
  }
}

impl rosidl_runtime_rs::Message for RobotInfo {
  type RmwMsg = super::msg::rmw::RobotInfo;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        robot_type: msg.robot_type.as_str().into(),
        controller_version: msg.controller_version,
        controller_version_text: msg.controller_version_text.as_str().into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        robot_type: msg.robot_type.as_str().into(),
      controller_version: msg.controller_version,
        controller_version_text: msg.controller_version_text.as_str().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      robot_type: msg.robot_type.to_string(),
      controller_version: msg.controller_version,
      controller_version_text: msg.controller_version_text.to_string(),
    }
  }
}


// Corresponds to marvin_msgs__msg__RobotFault

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct RobotFault {

    // This member is not documented.
    #[allow(missing_docs)]
    pub component: std::string::String,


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
    pub servo_error_codes: Vec<u32>,


    // This member is not documented.
    #[allow(missing_docs)]
    pub has_fault: bool,

}



impl Default for RobotFault {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::RobotFault::default())
  }
}

impl rosidl_runtime_rs::Message for RobotFault {
  type RmwMsg = super::msg::rmw::RobotFault;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        component: msg.component.as_str().into(),
        current_state: msg.current_state,
        commanded_state: msg.commanded_state,
        state_error_code: msg.state_error_code,
        servo_error_codes: msg.servo_error_codes.into(),
        has_fault: msg.has_fault,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        component: msg.component.as_str().into(),
      current_state: msg.current_state,
      commanded_state: msg.commanded_state,
      state_error_code: msg.state_error_code,
        servo_error_codes: msg.servo_error_codes.as_slice().into(),
      has_fault: msg.has_fault,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      component: msg.component.to_string(),
      current_state: msg.current_state,
      commanded_state: msg.commanded_state,
      state_error_code: msg.state_error_code,
      servo_error_codes: msg.servo_error_codes
          .into_iter()
          .collect(),
      has_fault: msg.has_fault,
    }
  }
}


// Corresponds to marvin_msgs__msg__Collimarker

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct Collimarker {

    // This member is not documented.
    #[allow(missing_docs)]
    pub vectors: Vec<geometry_msgs::msg::Vector3>,

}



impl Default for Collimarker {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::Collimarker::default())
  }
}

impl rosidl_runtime_rs::Message for Collimarker {
  type RmwMsg = super::msg::rmw::Collimarker;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        vectors: msg.vectors
          .into_iter()
          .map(|elem| geometry_msgs::msg::Vector3::into_rmw_message(std::borrow::Cow::Owned(elem)).into_owned())
          .collect(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        vectors: msg.vectors
          .iter()
          .map(|elem| geometry_msgs::msg::Vector3::into_rmw_message(std::borrow::Cow::Borrowed(elem)).into_owned())
          .collect(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      vectors: msg.vectors
          .into_iter()
          .map(geometry_msgs::msg::Vector3::from_rmw_message)
          .collect(),
    }
  }
}


// Corresponds to marvin_msgs__msg__VrController

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct VrController {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_hand_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_hand_pose: geometry_msgs::msg::Pose,

    /// trigger,joy_x,joy_y
    pub left_con_axes: Vec<f32>,

    /// sqz,A,B
    pub left_con_buttons: Vec<i32>,

    /// trigger,joy_x,joy_y
    pub right_con_axes: Vec<f32>,

    /// sqz,A,B
    pub right_con_buttons: Vec<i32>,

}



impl Default for VrController {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::VrController::default())
  }
}

impl rosidl_runtime_rs::Message for VrController {
  type RmwMsg = super::msg::rmw::VrController;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        left_hand_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.left_hand_pose)).into_owned(),
        right_hand_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.right_hand_pose)).into_owned(),
        left_con_axes: msg.left_con_axes.into(),
        left_con_buttons: msg.left_con_buttons.into(),
        right_con_axes: msg.right_con_axes.into(),
        right_con_buttons: msg.right_con_buttons.into(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        left_hand_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.left_hand_pose)).into_owned(),
        right_hand_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.right_hand_pose)).into_owned(),
        left_con_axes: msg.left_con_axes.as_slice().into(),
        left_con_buttons: msg.left_con_buttons.as_slice().into(),
        right_con_axes: msg.right_con_axes.as_slice().into(),
        right_con_buttons: msg.right_con_buttons.as_slice().into(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      left_hand_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.left_hand_pose),
      right_hand_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.right_hand_pose),
      left_con_axes: msg.left_con_axes
          .into_iter()
          .collect(),
      left_con_buttons: msg.left_con_buttons
          .into_iter()
          .collect(),
      right_con_axes: msg.right_con_axes
          .into_iter()
          .collect(),
      right_con_buttons: msg.right_con_buttons
          .into_iter()
          .collect(),
    }
  }
}


// Corresponds to marvin_msgs__msg__IKRequest

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct IKRequest {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_hand_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_hand_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_elbow_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_elbow_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub torso_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub head_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub pelvis_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_foot_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_foot_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_knee_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_knee_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub available: [bool; 11],


    // This member is not documented.
    #[allow(missing_docs)]
    pub joint_state: sensor_msgs::msg::JointState,

}



impl Default for IKRequest {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::IKRequest::default())
  }
}

impl rosidl_runtime_rs::Message for IKRequest {
  type RmwMsg = super::msg::rmw::IKRequest;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        left_hand_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.left_hand_pose)).into_owned(),
        right_hand_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.right_hand_pose)).into_owned(),
        left_elbow_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.left_elbow_pose)).into_owned(),
        right_elbow_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.right_elbow_pose)).into_owned(),
        torso_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.torso_pose)).into_owned(),
        head_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.head_pose)).into_owned(),
        pelvis_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.pelvis_pose)).into_owned(),
        left_foot_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.left_foot_pose)).into_owned(),
        right_foot_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.right_foot_pose)).into_owned(),
        left_knee_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.left_knee_pose)).into_owned(),
        right_knee_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.right_knee_pose)).into_owned(),
        available: msg.available,
        joint_state: sensor_msgs::msg::JointState::into_rmw_message(std::borrow::Cow::Owned(msg.joint_state)).into_owned(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        left_hand_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.left_hand_pose)).into_owned(),
        right_hand_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.right_hand_pose)).into_owned(),
        left_elbow_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.left_elbow_pose)).into_owned(),
        right_elbow_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.right_elbow_pose)).into_owned(),
        torso_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.torso_pose)).into_owned(),
        head_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.head_pose)).into_owned(),
        pelvis_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.pelvis_pose)).into_owned(),
        left_foot_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.left_foot_pose)).into_owned(),
        right_foot_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.right_foot_pose)).into_owned(),
        left_knee_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.left_knee_pose)).into_owned(),
        right_knee_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.right_knee_pose)).into_owned(),
        available: msg.available,
        joint_state: sensor_msgs::msg::JointState::into_rmw_message(std::borrow::Cow::Borrowed(&msg.joint_state)).into_owned(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      left_hand_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.left_hand_pose),
      right_hand_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.right_hand_pose),
      left_elbow_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.left_elbow_pose),
      right_elbow_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.right_elbow_pose),
      torso_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.torso_pose),
      head_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.head_pose),
      pelvis_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.pelvis_pose),
      left_foot_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.left_foot_pose),
      right_foot_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.right_foot_pose),
      left_knee_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.left_knee_pose),
      right_knee_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.right_knee_pose),
      available: msg.available,
      joint_state: sensor_msgs::msg::JointState::from_rmw_message(msg.joint_state),
    }
  }
}


// Corresponds to marvin_msgs__msg__IKResult

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct IKResult {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub available: [bool; 11],


    // This member is not documented.
    #[allow(missing_docs)]
    pub joint_state: sensor_msgs::msg::JointState,

}



impl Default for IKResult {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::IKResult::default())
  }
}

impl rosidl_runtime_rs::Message for IKResult {
  type RmwMsg = super::msg::rmw::IKResult;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        available: msg.available,
        joint_state: sensor_msgs::msg::JointState::into_rmw_message(std::borrow::Cow::Owned(msg.joint_state)).into_owned(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        available: msg.available,
        joint_state: sensor_msgs::msg::JointState::into_rmw_message(std::borrow::Cow::Borrowed(&msg.joint_state)).into_owned(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      available: msg.available,
      joint_state: sensor_msgs::msg::JointState::from_rmw_message(msg.joint_state),
    }
  }
}


// Corresponds to marvin_msgs__msg__VrBody

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct VrBody {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_elbow_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_elbow_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub torso_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub head_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub pelvis_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_foot_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_foot_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub left_knee_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub right_knee_pose: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub available: [bool; 9],

}



impl Default for VrBody {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::VrBody::default())
  }
}

impl rosidl_runtime_rs::Message for VrBody {
  type RmwMsg = super::msg::rmw::VrBody;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        left_elbow_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.left_elbow_pose)).into_owned(),
        right_elbow_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.right_elbow_pose)).into_owned(),
        torso_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.torso_pose)).into_owned(),
        head_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.head_pose)).into_owned(),
        pelvis_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.pelvis_pose)).into_owned(),
        left_foot_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.left_foot_pose)).into_owned(),
        right_foot_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.right_foot_pose)).into_owned(),
        left_knee_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.left_knee_pose)).into_owned(),
        right_knee_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.right_knee_pose)).into_owned(),
        available: msg.available,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        left_elbow_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.left_elbow_pose)).into_owned(),
        right_elbow_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.right_elbow_pose)).into_owned(),
        torso_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.torso_pose)).into_owned(),
        head_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.head_pose)).into_owned(),
        pelvis_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.pelvis_pose)).into_owned(),
        left_foot_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.left_foot_pose)).into_owned(),
        right_foot_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.right_foot_pose)).into_owned(),
        left_knee_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.left_knee_pose)).into_owned(),
        right_knee_pose: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.right_knee_pose)).into_owned(),
        available: msg.available,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      left_elbow_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.left_elbow_pose),
      right_elbow_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.right_elbow_pose),
      torso_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.torso_pose),
      head_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.head_pose),
      pelvis_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.pelvis_pose),
      left_foot_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.left_foot_pose),
      right_foot_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.right_foot_pose),
      left_knee_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.left_knee_pose),
      right_knee_pose: geometry_msgs::msg::Pose::from_rmw_message(msg.right_knee_pose),
      available: msg.available,
    }
  }
}


