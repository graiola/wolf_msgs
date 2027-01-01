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

## Interfaces

The authoritative definitions are in [msg/](msg/), [srv/](srv/) and
[CMakeLists.txt](CMakeLists.txt). The installed interface groups are:

| Group | Message or service types |
| --- | --- |
| MPC transport | `MpcObservation`, `MpcState`, `MpcInput` |
| Coupled MPC transport | `LocoManipulationObservation`, `LocoManipulationPolicy` |
| Task and reference state | `Cartesian`, `CartesianTask`, `Com`, `ComTask`, `Postural`, `PosturalTask`, `Wrench`, `WrenchTask` |
| Locomotion telemetry | `ControllerState`, `CapturePoint`, `ContactForces`, `FootHolds`, `FrictionCones`, `TerrainEstimation` |
| Services | `Float32`, `SetPose`, `SetPoseStamped`, `String`, `TaskInfo`, `TaskName` |

MPC state/input messages carry float arrays. Their lengths, order, named joint
and contact mapping, frames and freshness requirements are enforced by the
[controller MPC contract](https://github.com/graiola/wolf_controller/blob/master/docs/mpc_ros2_contract.md),
not by the array type itself. Task references carry explicit joint names or
frame information as required by the receiver. See the
[WBID reference contract](https://github.com/graiola/wolf_wbid/blob/master/docs/external_mpc_references.md)
before implementing a publisher. Navigation belongs to the consuming ROS 2 Nav2
application rather than this interface package.

The `spot_kinova_v1` profile uses version 3 and a separate observation and
policy topic. The controller supplies an epoch for each active session. Policies
echo that epoch and carry a strictly increasing sequence, a simulation stamp,
and the complete set of base, foot, contact and actuator references. The
actuator and foot arrays follow the names negotiated with the controller.
