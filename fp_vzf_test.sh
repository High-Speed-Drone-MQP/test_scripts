#!/bin/bash

# Fast-Planner test script with NMPC integration
# This script runs PX4 simulation, Fast-Planner, Bridge, and NMPC control
# ROS 2 workspace = directory that contains test_scripts (this script).
# ACP_DIR = root for external apps: PX4, MicroXrceDDS, Gazebo, QGC (not part of the workspace).

WS="$(cd "$(dirname "$0")/.." && pwd)"
ACP_DIR="${ACP_DIR:-$HOME/Documents/ACP}"
session_name='diffl'

echo "Starting Fast-Planner + NMPC test + VizFlyt Renderer"
echo "World: default"
echo "ROS 2 workspace: $WS"
echo "ACP_DIR (external apps): $ACP_DIR"

# Source the normal ROS 2 workspace set up at the beginning (install/setup.bash)
ws="source $WS/install/setup.bash && cd $WS"

tmux new-session -d -s $session_name \; \
    send-keys -t $session_name:0.0 'ws' C-m \; \
    split-window -h -t $session_name:0 \; \
    select-pane -t $session_name:0.1 \; \
    split-window -v -t $session_name:0.1 \; \
    split-window -v -t $session_name:0.1 \; \
    split-window -v -t $session_name:0.1 \; \
    split-window -v -t $session_name:0.1 \; \
    select-pane -t $session_name:0.1 \; \
    send-keys -t $session_name:0.2 'qgc' C-m \; \
    send-keys -t $session_name:0.3 'ws && exec MicroXRCEAgent udp4 -p 8888' C-m \; \
    send-keys -t $session_name:0.1 "ws && cd $ACP_DIR/PX4-Autopilot-INDI && make px4_sitl gz_x500" C-m \; \
    send-keys -t $session_name:0.4 'ws && exec ros2 run ros_gz_bridge parameter_bridge /clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock' C-m \; \
    send-keys -t $session_name:0.5 "ws && exec rviz2 -d $WS/src/acp-autonomy-stack/config/eagle/sitl_px4.rviz" C-m \; \
    select-pane -t $session_name:0.0 \; \
    split-window -v -t $session_name:0.0 \; \
    select-pane -t $session_name:0.0 \; \
    send-keys -t $session_name:0.1 "ws && exec ros2 launch acp_autonomy gazebo_fp_vizflyt.launch.py" C-m \; \
    attach -t $session_name \;


#send-keys -t $session_name:0.1 "ws && exec ros2 launch arpl_autonomy race_fastplanner_nmpc.launch.py" C-m \; \
# ros2 launch acp_autonomy gazebo_fp_vizflyt.launch.py
echo ""
echo "Test session started"
echo "Pane 0.0: Manual ROS commands"
echo "Pane 0.1: PX4 SITL (will auto-arm after 14s)"
echo "Pane 0.6: Fast-Planner + Bridge + NMPC control stack + VizFlyt Renderer"
echo ""
echo "Usage: ./fp_vzf_test.sh [world]"

##use this to run the fastplanner state machine

# ros2 run mav_manager_test fastplanner_test
