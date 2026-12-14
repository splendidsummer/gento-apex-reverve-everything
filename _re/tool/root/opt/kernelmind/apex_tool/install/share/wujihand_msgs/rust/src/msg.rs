#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};



// Corresponds to wujihand_msgs__msg__HandDiagnostics

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct HandDiagnostics {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,

    /// Hand identification
    /// "left" or "right"
    pub handedness: std::string::String,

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
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::HandDiagnostics::default())
  }
}

impl rosidl_runtime_rs::Message for HandDiagnostics {
  type RmwMsg = super::msg::rmw::HandDiagnostics;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        handedness: msg.handedness.as_str().into(),
        system_temperature: msg.system_temperature,
        input_voltage: msg.input_voltage,
        joint_temperatures: msg.joint_temperatures,
        error_codes: msg.error_codes,
        enabled: msg.enabled,
        effort_limits: msg.effort_limits,
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        handedness: msg.handedness.as_str().into(),
      system_temperature: msg.system_temperature,
      input_voltage: msg.input_voltage,
        joint_temperatures: msg.joint_temperatures,
        error_codes: msg.error_codes,
        enabled: msg.enabled,
        effort_limits: msg.effort_limits,
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      handedness: msg.handedness.to_string(),
      system_temperature: msg.system_temperature,
      input_voltage: msg.input_voltage,
      joint_temperatures: msg.joint_temperatures,
      error_codes: msg.error_codes,
      enabled: msg.enabled,
      effort_limits: msg.effort_limits,
    }
  }
}


