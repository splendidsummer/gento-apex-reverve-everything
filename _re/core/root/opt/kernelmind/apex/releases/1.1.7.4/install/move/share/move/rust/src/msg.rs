#[cfg(feature = "serde")]
use serde::{Deserialize, Serialize};



// Corresponds to move__msg__State

// This struct is not documented.
#[allow(missing_docs)]

#[cfg_attr(feature = "serde", derive(Deserialize, Serialize))]
#[derive(Clone, Debug, PartialEq, PartialOrd)]
pub struct State {

    // This member is not documented.
    #[allow(missing_docs)]
    pub header: std_msgs::msg::Header,


    // This member is not documented.
    #[allow(missing_docs)]
    pub speed: geometry_msgs::msg::Twist,


    // This member is not documented.
    #[allow(missing_docs)]
    pub odometry: geometry_msgs::msg::Pose,


    // This member is not documented.
    #[allow(missing_docs)]
    pub is_soft_auto: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub is_hard_auto: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub is_joystick_on: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub is_handle_on: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub is_parking_mode: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub is_avoid: bool,


    // This member is not documented.
    #[allow(missing_docs)]
    pub avoid_points: Vec<geometry_msgs::msg::Point>,

}



impl Default for State {
  fn default() -> Self {
    <Self as rosidl_runtime_rs::Message>::from_rmw_message(super::msg::rmw::State::default())
  }
}

impl rosidl_runtime_rs::Message for State {
  type RmwMsg = super::msg::rmw::State;

  fn into_rmw_message(msg_cow: std::borrow::Cow<'_, Self>) -> std::borrow::Cow<'_, Self::RmwMsg> {
    match msg_cow {
      std::borrow::Cow::Owned(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Owned(msg.header)).into_owned(),
        speed: geometry_msgs::msg::Twist::into_rmw_message(std::borrow::Cow::Owned(msg.speed)).into_owned(),
        odometry: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Owned(msg.odometry)).into_owned(),
        is_soft_auto: msg.is_soft_auto,
        is_hard_auto: msg.is_hard_auto,
        is_joystick_on: msg.is_joystick_on,
        is_handle_on: msg.is_handle_on,
        is_parking_mode: msg.is_parking_mode,
        is_avoid: msg.is_avoid,
        avoid_points: msg.avoid_points
          .into_iter()
          .map(|elem| geometry_msgs::msg::Point::into_rmw_message(std::borrow::Cow::Owned(elem)).into_owned())
          .collect(),
      }),
      std::borrow::Cow::Borrowed(msg) => std::borrow::Cow::Owned(Self::RmwMsg {
        header: std_msgs::msg::Header::into_rmw_message(std::borrow::Cow::Borrowed(&msg.header)).into_owned(),
        speed: geometry_msgs::msg::Twist::into_rmw_message(std::borrow::Cow::Borrowed(&msg.speed)).into_owned(),
        odometry: geometry_msgs::msg::Pose::into_rmw_message(std::borrow::Cow::Borrowed(&msg.odometry)).into_owned(),
      is_soft_auto: msg.is_soft_auto,
      is_hard_auto: msg.is_hard_auto,
      is_joystick_on: msg.is_joystick_on,
      is_handle_on: msg.is_handle_on,
      is_parking_mode: msg.is_parking_mode,
      is_avoid: msg.is_avoid,
        avoid_points: msg.avoid_points
          .iter()
          .map(|elem| geometry_msgs::msg::Point::into_rmw_message(std::borrow::Cow::Borrowed(elem)).into_owned())
          .collect(),
      })
    }
  }

  fn from_rmw_message(msg: Self::RmwMsg) -> Self {
    Self {
      header: std_msgs::msg::Header::from_rmw_message(msg.header),
      speed: geometry_msgs::msg::Twist::from_rmw_message(msg.speed),
      odometry: geometry_msgs::msg::Pose::from_rmw_message(msg.odometry),
      is_soft_auto: msg.is_soft_auto,
      is_hard_auto: msg.is_hard_auto,
      is_joystick_on: msg.is_joystick_on,
      is_handle_on: msg.is_handle_on,
      is_parking_mode: msg.is_parking_mode,
      is_avoid: msg.is_avoid,
      avoid_points: msg.avoid_points
          .into_iter()
          .map(geometry_msgs::msg::Point::from_rmw_message)
          .collect(),
    }
  }
}


