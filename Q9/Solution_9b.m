mdl_puma560 %loading the robot
p560

%finding the positions for the different working poses
qz= ([0,0,0,0,0,0]) %position of zero angle
qr = ([0,pi/2,-pi/2,0,0,0]) %position of ready- straight vertical arm
qs= ([0,0,-pi/2,0,0,0]) %position of stretch- arm straight and horizontal
qn =([0,pi/4,-pi,pi/4,0,0]) %position of arm in dextrous working

p560.plot(qz)
p560.plot(qr)
p560.plot(qs)
p560.plot(qn)