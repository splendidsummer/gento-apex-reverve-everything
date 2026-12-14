#!/usr/bin/env bash
source /opt/ros/humble/setup.bash
source /opt/kernelmind/apex_camera/install/setup.bash
export PYTHONPATH="/opt/kernelmind/apex_camera/python/vendor${PYTHONPATH:+:${PYTHONPATH}}"
export PYTHONNOUSERSITE=1
