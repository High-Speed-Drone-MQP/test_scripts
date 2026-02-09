#!/bin/bash

ACP_DIR=~/Documents/ACP
session_name='diffl'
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
    send-keys -t $session_name:0.1 "ws && cd $ACP_DIR/PX4-Autopilot-INDI && exec make px4_sitl gz_x500_depth" C-m \; \
    send-keys -t $session_name:0.4 'ws && exec ros2 run ros_gz_bridge parameter_bridge /depth_camera@sensor_msgs/msg/Image@gz.msgs.Image /depth_camera/points@sensor_msgs/msg/PointCloud2@gz.msgs.PointCloudPacked /camera_info@sensor_msgs/msg/CameraInfo@gz.msgs.CameraInfo /world/default/model/x500_depth_0/link/camera_link/sensor/IMX214/image@sensor_msgs/msg/Image@gz.msgs.Image' C-m \; \
    send-keys -t $session_name:0.5 "ws && exec rviz2" C-m \; \
    select-pane -t $session_name:0.0 \; \
    attach -t $session_name \;


