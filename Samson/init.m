clear all;

%parametry obiektu nieholonomicznego
L=0.3;
Rk=0.075;
Iz=6.609;
Mp=97;
Mk=5;

%trajektoria zadana
Omegad=1; 
Rd=2;

%parametry sterownika kinematycznego
k1=1;
k2=10;

%dynamika obiektu
Mc=Mp+2*Mk;
Ixx=0.5*Mk*Rk^2;
Izz=Mk*Rk^2/4;
Ic=Iz+2*Izz+2*Mk*L^2;

%parametry sterownika dynamicznego
kd=1;
Kd=[kd 0;
    0 kd];

out=sim("projekt.slx");