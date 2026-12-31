# MPC observation using the controller's accumulated model time (seconds, not wall-clock time).
float64        time
MpcState       state
MpcInput       input
int8           mode        # Four-contact bit mask: LF=8, RF=4, LH=2, RH=1.
