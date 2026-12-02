# wolf_msgs

ROS 2 messages and services for WoLF locomotion, whole-body tasks, estimation and
the embedded MPC transport. Interfaces are generated with
`rosidl_default_generators` in the ROS 2 Jazzy ament/colcon workspace.

The compiled interfaces ship in the Docker application image built by
[wolf-setup](https://github.com/graiola/wolf-setup), alongside the controller,
planner and robot descriptions. Its entrypoint loads the installed environment;
deployment does not install a host WoLF workspace. For source development or
image maintenance, run the following inside a prepared builder/development
container:

```bash
colcon build --packages-select wolf_msgs
source install/setup.bash
ros2 interface show wolf_msgs/msg/MpcObservation
```

MPC state, input and observation messages are owned by WoLF and do not depend on
OCS2 message packages. Task references carry explicit joint names or frame
information where required by the receiver contract. See the `wolf_controller`
MPC contract and `wolf_wbid` external-reference documentation before implementing
a publisher.

The retired navigation-specific interfaces (`MapAnnotation`, `MapAnnotations`,
`Waypoint`, `Object`, `ObjectArray`, `Home`, `NavigationExecutionStatus`,
`AddWaypoint`, `AddWaypoints`, `ComputeInference`, `GetNavigationCapabilities`)
and the ROS 1 build are removed. Navigation is handled by the ROS 2 Nav2/Tactix
integration; no legacy migration adapter is provided.
