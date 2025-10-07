
%Define the Joints and the parameters
L1 = Link([0, 0, 0, 0, 0]);  % sigma = 0 (revolute)
L2 = Link([0, 0, 0, -pi/2, 1]);  % sigma = 1 (prismatic)
L2.qlim = [0 5];  % Set limits for d2

L3 = Link([0, 0, 0, 0, 1]);  % sigma = 1 (prismatic)
L3.qlim = [0 5];  % Set limits for d3

%Creating the robot
RPP = SerialLink([L1 L2 L3], 'name', 'RPP_robot');
%To view te DH table
RPP.display()

% Set joint values
q = [pi/2, 2, 3];  % theta1(For revolute joint), d2(for prismatic), d3(for prismatic)

% Plot robot
figure;
RPP.plot(q);
title('RPP Robot Sketch');