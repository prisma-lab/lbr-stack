# lbr-stack
ROS 2 packages for the KUKA LBR, including communication to the real robot via the Fast Robot Interface and integration with ros2. These packages are taken from ([FRI](https://github.com/lbr-stack/fri)),  ([lbr_fri_ros2_stack](https://github.com/lbr-stack/lbr_fri_ros2_stack), and adapted in ready-to-use packages compliant with our version of FRI. This repo can be placed as it is into src folder of your ROS2 workspace.

[![License](https://img.shields.io/github/license/lbr-stack/lbr_fri_ros2_stack)](https://github.com/lbr-stack/lbr_fri_ros2_stack/tree/humble?tab=Apache-2.0-1-ov-file#readme) 
[![Documentation Status](https://readthedocs.org/projects/lbr-stack/badge/?version=latest)](https://lbr-stack.readthedocs.io/en/latest/?badge=latest)
[![JOSS](https://joss.theoj.org/papers/c43c82bed833c02503dd47f2637192ef/status.svg)](https://joss.theoj.org/papers/c43c82bed833c02503dd47f2637192ef) 
[![Code Style: Black](https://img.shields.io/badge/code%20style-black-000000.svg)](https://github.com/psf/black)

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
    mkdir -p <YOUR_PATH_TO_WORKSPACE>/src && cd src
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
    
## Real hardware demo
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

3. On the robot side, from teach pendant, select the application for command the robot in position through FRI in joint impedance mode.
Click on Applications -> select FRI_position_cart_impedance -> click play (on teach pendant left side, green button)

### 3. Client side: compile and run application
1. In terminal 1, launch the robot driver
```sh
ros2 launch lbr_bringup hardware.launch.py \
    ctrl:=lbr_joint_position_command_controller \
    model:=iiwa7 # [iiwa7, iiwa14, med7, med14]
```

2. In terminal 2, run the node to command the pose (internally it performs inverse kinematics)
```sh
ros2 run lbr_demos_advanced_cpp pose_control --ros-args \
    -r __ns:=/lbr
```

3. In terminal 3, run the test for publishing trajectory (this will be substituted by pushing controller)
```sh
ros2 run lbr_demos_advanced_cpp pose_planning --ros-args \
    -r __ns:=/lbr
```

Now, run the [demos](https://lbr-stack.readthedocs.io/en/latest/lbr_fri_ros2_stack/lbr_demos/doc/lbr_demos.html). To get started with the real robot, checkout the [Hardware Setup](https://lbr-stack.readthedocs.io/en/latest/lbr_fri_ros2_stack/lbr_fri_ros2_stack/doc/hardware_setup.html).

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

