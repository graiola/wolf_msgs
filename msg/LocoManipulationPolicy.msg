# One complete reference sample for the active controller epoch.
std_msgs/Header header
uint32 version
string profile
uint64 epoch
uint64 sequence
geometry_msgs/Pose base_pose
geometry_msgs/Twist base_twist
geometry_msgs/Point[4] foot_position
geometry_msgs/Vector3[4] foot_velocity
geometry_msgs/Vector3[4] contact_force
bool[4] contact
float64[16] joint_position
float64[16] joint_velocity
