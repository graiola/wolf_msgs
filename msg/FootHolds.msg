# Desired and virtual footholds indexed by foot name; controller publishes its base-link frame in the header.
std_msgs/Header header
string[] name
geometry_msgs/Vector3[] desired_foothold
geometry_msgs/Vector3[] virtual_foothold
