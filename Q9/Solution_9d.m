mdl_puma560 %loading the robot
p560

%finding the positions for the different working poses
qz= ([0,0,0,0,0,0]); %position of zero angle

T = transl(0,0,2.5) * trotx(deg2rad(95));
p560.tool = T  ; %associating the transformation of the arm with the puna560 robot

%plotting the transformation for the robot arm
p560.plot(p560.qz) %plotting the transformation for the zero angle configuration
title("Puma560 after translation about origin at 25.m and rotation about x axis at 95 degrees");
