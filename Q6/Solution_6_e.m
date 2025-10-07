syms theta d1 d2 d3
A1= [cos(theta) -sin(theta) 0 0 ; sin(theta) cos(theta) 0 0 ; 0 0 1 d1; 0 0 0 1]
A2 = [1 0 0 0 ; 0 0 1 0; 0 -1 0 d2; 0 0 0 1]
A3 = [1 0 0 0; 0 1 0 0; 0 0 1 d3; 0 0 0 1]
T0= A1*A2
display(T0)
T= A1*A2*A3 
display(T)