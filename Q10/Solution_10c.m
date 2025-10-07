
% Define symbolic constants all the values have been assumed here
d1 = 0.5;   
a2 = 0.3;   % link length
d3 = 0.6;   % vertical offset (as shown in figure)
d4 = 0.2;
d6 = 0.1;

L(1) = Link([0,  d1, 0,      0]);          % θ1
L(2) = Link([0,  0,  0,     -pi/2]);       % θ2
L(3) = Link([0,  d3, a2,     0]);          % θ3
L(4) = Link([0,  d4, 0,      pi/2]);       % θ4
L(5) = Link([0,  0,  0,     -pi/2]);       % θ5
L(6) = Link([0,  d6, 0,      0]);          % θ6

% Defining the robot
myRobot = SerialLink(L, 'name', '6R_Robot');
% Defining the joint angles- assumed
q = [0 pi/4 0 pi/6 pi/3 pi/4];

% Compute forward kinematics and transformation
T06 = myRobot.fkine(q);

% Display the transformation matrix
disp(T06);
