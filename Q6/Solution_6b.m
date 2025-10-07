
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

for theta1 = linspace(0, 2*pi, 100) %Generates 100 evenly spaced values from 0 to 360 degree radians
    q = [theta1, 5, 5];  % Theta1 changes from 0 to 360 degrees and 5,5 are extensions for joint 2 and 3
    RPP.plot(q); %draws the current configuration
    pause(0.05); %adds a short pause
end
