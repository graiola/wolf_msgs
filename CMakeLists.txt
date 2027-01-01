cmake_minimum_required(VERSION 3.16)
project(wolf_msgs)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(std_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(sensor_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "msg/CapturePoint.msg"
  "msg/Cartesian.msg"
  "msg/CartesianTask.msg"
  "msg/Com.msg"
  "msg/ComTask.msg"
  "msg/ContactForces.msg"
  "msg/ControllerState.msg"
  "msg/FootHolds.msg"
  "msg/FrictionCones.msg"
  "msg/LocoManipulationObservation.msg"
  "msg/LocoManipulationPolicy.msg"
  "msg/MpcInput.msg"
  "msg/MpcObservation.msg"
  "msg/MpcState.msg"
  "msg/Postural.msg"
  "msg/PosturalTask.msg"
  "msg/TerrainEstimation.msg"
  "msg/Wrench.msg"
  "msg/WrenchTask.msg"
  "srv/Float32.srv"
  "srv/SetPose.srv"
  "srv/SetPoseStamped.srv"
  "srv/String.srv"
  "srv/TaskInfo.srv"
  "srv/TaskName.srv"
  DEPENDENCIES std_msgs geometry_msgs sensor_msgs)
ament_export_dependencies(rosidl_default_runtime)
ament_package()
