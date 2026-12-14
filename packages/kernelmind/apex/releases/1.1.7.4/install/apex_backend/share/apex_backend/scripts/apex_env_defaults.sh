#!/usr/bin/env bash
# Central defaults for /etc/apex/apex.env — the single place to change a
# default value. Sourced by install_systemd_services.sh.
#
# Precedence at install time: CLI flag / environment override > value already
# present in /etc/apex/apex.env > the defaults below. Dynamic values that
# depend on the run user (HOME, BAG_STORAGE_ROOT, PYTHONPATH) or on the
# dnsmasq host IP (DHCP range and Gento robot IP) are derived in
# install_systemd_services.sh instead.

# ── ROS / workspace ──────────────────────────────────────────────────────────
# Used when no APEX_ROS_SETUP is configured and /opt/ros/*/setup.bash detection
# fails.
DEFAULT_APEX_ROS_SETUP="/opt/ros/humble/setup.bash"
DEFAULT_APEX_WS_SETUP="/opt/kernelmind/apex/install/setup.bash"
DEFAULT_APEX_ROS_NAMESPACE="tj"
DEFAULT_ROS_DOMAIN_ID="0"
DEFAULT_ROS_LOCALHOST_ONLY="0"
DEFAULT_ROS_LOG_DIR="/var/log/apex/ros"
DEFAULT_APEX_DDS="fastdds"                   # fastdds | cyclone
DEFAULT_APEX_CYCLONEDDS_INTERFACE=""         # empty -> APEX_DNSMASQ_INTERFACE

# ── Backend ──────────────────────────────────────────────────────────────────
DEFAULT_APEX_BACKEND_HOST="0.0.0.0"
DEFAULT_APEX_BACKEND_PORT="8080"
PREVIOUS_DEFAULT_APEX_CORS_ALLOWED_ORIGINS="http://6.6.7.61,http://6.6.7.61:3000,http://localhost:3000,http://127.0.0.1:3000"
DEFAULT_APEX_CORS_ALLOWED_ORIGINS="*"
PREVIOUS_DEFAULT_APEX_CONFIG_ALLOW_UNSECURED_WRITES="0"
DEFAULT_APEX_CONFIG_ALLOW_UNSECURED_WRITES="1"
DEFAULT_APEX_CONFIG_MAX_BODY_BYTES="2097152"
DEFAULT_APEX_CONFIG_JOINT_STATE_STALE_SEC="1.0"
DEFAULT_APEX_CONFIG_MAX_SAFE_JOINT_VELOCITY_RAD_S="0.02"
DEFAULT_APEX_CONFIG_REQUIRED_STATIONARY_SEC="1.0"

# ── Robot ────────────────────────────────────────────────────────────────────
DEFAULT_APEX_ROBOT_PLATFORM="gento"          # gento | pro
DEFAULT_APEX_ROBOT_MODEL_GENTO="Gento_luna_v2"        # Gento_luna_v2 | Gento_luna_v3_615 | Gento_luna_v3_680 | Gento_luna_v3_750 | Gento_skye_v1 | Gento_skye_v2_920
DEFAULT_APEX_ROBOT_MODEL_PRO="pro_m6s_696_new" # pro_arm_base format
DEFAULT_APEX_ROBOT_IP_PRO="6.6.7.190"
DEFAULT_APEX_COMPUTE_PLATFORM="orin"         # orin | thor
DEFAULT_APEX_TELEOP_MODE="controller"        # controller | dexhand

# ── Python ───────────────────────────────────────────────────────────────────
# Skip user site-packages in service subprocesses (cmeel.pth noise otherwise).
DEFAULT_PYTHONNOUSERSITE="1"

# ── DNSMasq ──────────────────────────────────────────────────────────────────
DEFAULT_APEX_ENABLE_DNSMASQ="0"
DEFAULT_APEX_DNSMASQ_INTERFACE="eth0"
DEFAULT_APEX_DNSMASQ_HOST_IP="192.168.10.1"  # /24 mask fixed; DHCP range derived
DEFAULT_APEX_DNSMASQ_LEASE_TIME="12h"
