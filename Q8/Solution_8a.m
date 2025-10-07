import ETS2.* %importing the toolbox
%setting the values for a1 and a2
a1=1
a2=1

E= ETS2.Rz('q1')*ETS2.Tx(a1)*ETS2.Rz('q2')*ETS2.Tx(a2)

%setting the given angles
q1= 45
q2= 60

%the forward kinematics is observed as:
T= E.fkine([45,60],'deg');

disp(T)