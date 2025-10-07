k = [1; 1; 1] / sqrt(3);
theta = pi/2;

K = [  0     -k(3)   k(2);
       k(3)   0     -k(1);
      -k(2)   k(1)   0   ];

R = eye(3) + sin(theta)*K + (1-cos(theta))*(K*K);  

disp(R)