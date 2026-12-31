# Named contact data. All per-contact arrays are indexed by name; the controller publishes positions and force vectors in its world frame.
# contact is estimated support state; des_contact is the requested support state.
std_msgs/Header header
string[] name
bool[] contact
bool[] des_contact
geometry_msgs/Vector3[] contact_positions
geometry_msgs/Wrench[] des_contact_forces
geometry_msgs/Wrench[] contact_forces
