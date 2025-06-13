# lbr-stack
ROS2 packages for the KUKA LBR, including communication to the real robot via the Fast Robot Interface. These packages are taken from [FRI](https://github.com/lbr-stack/fri),  [lbr_fri_ros2_stack](https://github.com/lbr-stack/lbr_fri_ros2_stack), and adapted in ready-to-use packages compliant with our version of FRI. This repo can be placed as it is into src folder of your ROS2 workspace. You can either run it on your host machine, or in a Docker container.


<body>
    <table>
        <tr>
            <th align="left" width="25%">LBR IIWA 7 R800</th>
            <th align="left" width="25%">LBR IIWA 14 R820</th>
            <th align="left" width="25%">LBR Med 7 R800</th>
            <th align="left" width="25%">LBR Med 14 R820</th>
        </tr>
        <tr>
            <td align="center"><img src="https://raw.githubusercontent.com/lbr-stack/lbr_fri_ros2_stack/humble/lbr_fri_ros2_stack/doc/img/foxglove/iiwa7_r800.png" alt="LBR IIWA 7 R800"></td>
            <td align="center"><img src="https://raw.githubusercontent.com/lbr-stack/lbr_fri_ros2_stack/humble/lbr_fri_ros2_stack/doc/img/foxglove/iiwa14_r820.png" alt="LBR IIWA 14 R820"></td>
            <td align="center"><img src="https://raw.githubusercontent.com/lbr-stack/lbr_fri_ros2_stack/humble/lbr_fri_ros2_stack/doc/img/foxglove/med7_r800.png" alt="LBR Med 7 R800"></td>
            <td align="center"><img src="https://raw.githubusercontent.com/lbr-stack/lbr_fri_ros2_stack/humble/lbr_fri_ros2_stack/doc/img/foxglove/med14_r820.png" alt="LBR Med 14 R820"></td>
        </tr>
    </table>
</body>

## Documentation
Full documentation available on [Read the Docs](https://lbr-stack.readthedocs.io/en/latest).

## Quick Start
1. Install ROS 2 development tools

    ```shell
    sudo apt install ros-dev-tools
    ```

2. Create a workspace, clone, and install dependencies

    ```shell
    source /opt/ros/humble/setup.bash
    export FRI_CLIENT_VERSION=1.11
    mkdir -p <YOUR_PATH_TO_ROS2_WORKSPACE>/src && cd src
    git clone https://github.com/prisma-lab/lbr-stack.git
    rosdep install --from-paths src -i -r -y
    ```

3. Build

    ```shell
    colcon build --symlink-install
    ```

4. In terminal 1, launch a mock setup via

    ```shell
    source install/setup.bash
    ros2 launch lbr_bringup mock.launch.py \
        model:=iiwa7 # [iiwa7, iiwa14, med7, med14]
    ```

> [!TIP]
> List all arguments for the launch file via `ros2 launch lbr_bringup mock.launch.py -s`

5. In terminal 2, visualize the setup via

    ```shell
    source install/setup.bash
    ros2 launch lbr_bringup rviz.launch.py \
        rviz_cfg_pkg:=lbr_bringup \
        rviz_cfg:=config/mock.rviz
    ```
    
## Docker
If you want to run this package inside a docker container (recommended), you can do the following steps.

1. After you cloned the repo (`git clone https://github.com/prisma-lab/lbr-stack.git`), navigate inside the docker folder and rearrange the workspace
    ```shell
    cd <YOUR_PATH_TO_REPO>/docker
    chmod +x create_docker_ws.sh
    ./create_docker_ws.sh
    ```
This creates a workspace lbr_docker_ws in which the src folder contains the code. 

2. Navigate to the root folder of the docker workspace, build the docker image and run the container.
    ```shell
    cd ..
    source docker/container_build.sh
    ```
The src folder is mounted to the src folder of a ros2 workspace inside the container. In the container, all the dependencies of the lbr-stack are automatically installed. You can add your other packages in the src folder, and you can customize the Dockerfile to add other dependencies you need. The password for sudo in the container is `sudo`.
    
## Real hardware
### 1. Connect to the robot
1. Turn on the robot power switch (turn it off and again turn it on until the robot works)

2. Connect your computer to the network NETGEAR switch

3. Set your static IP address 
Settings -> Network -> Wired -> settings icon -> tab IPv4 -> method = manual -> in Address write 172.31.1.145 netmask 255.255.255.0.

4. Verify your connection state with Kuka whose ip is 172.31.1.147.
```sh
ping 172.31.1.147
```
### 2. Remote side: run the application
1. From teach pendant, switch on aut mode
teach pendant -> turn right the key -> select AUT -> turn left the key.

2. On the robot side, for Calibration:
Click on Applications -> select PositionAndGSMReferncing -> click play (on teach pendant left side, green button)

3. On the robot side, from teach pendant, select your application for command the robot through FRI. For example,
Click on Applications -> select FRI_position_cart_impedance -> click play (on teach pendant left side, green button)

### 3. Client side: compile and run application
1. In terminal 1, launch the robot drivers. If you need to command the pose in Cartesian space, launch
```sh
ros2 launch lbr_bringup hardware_pose_control.launch.py
```
The pose can be commanded on the topic `/lbr/command/pose`, while the actual pose and twist of the end-effector can be read on the topics `/lbr/state/pose`, `/lbr/state/twist`.
Instead, if you need to command the joint position, launch
```sh
ros2 launch lbr_bringup hardware_pose_streaming.launch.py
```
The joints can be commanded on the topic `/lbr/command/joint_position`, while the actual pose and twist of the end-effector can be read on the topics `/lbr/state/pose`, `/lbr/state/twist`.
Both of these launch options are set for lbr iiwa 7 in position control mode. If you need to change the robot or the control mode, you can run the hardware bringup node with different arguments
```sh
ros2 launch lbr_bringup hardware.launch.py \
    ctrl:=lbr_joint_position_command_controller \
    model:=iiwa7 # [iiwa7, iiwa14, med7, med14]
```

2. In terminal 2, you can run the test for publishing the cartesian pose for lbr iiwa 7 in position control mode
```sh
ros2 run lbr_demos_advanced_cpp pose_planning --ros-args \
    -r __ns:=/lbr
```
or joint trajectory
```sh
ros2 run lbr_demos_cpp joint_sine_overlay --ros-args -r __ns:=/lbr
```

Check how to run other [demos](https://lbr-stack.readthedocs.io/en/latest/lbr_fri_ros2_stack/lbr_demos/doc/lbr_demos.html). For further details on hadrware, checkout the [Hardware Setup](https://lbr-stack.readthedocs.io/en/latest/lbr_fri_ros2_stack/lbr_fri_ros2_stack/doc/hardware_setup.html).

## Citation
```
@article{Huber2024,
  doi       = {10.21105/joss.06138},
  url       = {https://doi.org/10.21105/joss.06138},
  year      = {2024},
  publisher = {The Open Journal},
  volume    = {9},
  number    = {103},
  pages     = {6138},
  author    = {Martin Huber and Christopher E. Mower and Sebastien Ourselin and Tom Vercauteren and Christos Bergeles},
  title     = {LBR-Stack: ROS 2 and Python Integration of KUKA FRI for Med and IIWA Robots},
  journal   = {Journal of Open Source Software}
}
```

