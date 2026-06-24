%clear all;

%parametry obiektu nieholonomicznego
L=0.3;
Rk=0.075;
Iz=6.609;
Mp=97;
Mk=5;

%pozycja startowa monocykla
start_x=0; 
start_y=-7;
start_theta=pi/12;

%pozycja punktu docelowego
cel_x=5;
cel_y=4;
cel_theta=0;

%parametry sterownika Astolfiego
k1=2;                                % k1 > 0
p2=-8;                               % p2 + k1 < 0         =>    p2 < -k1
p3=12;                                % k1(p2 + p3) > 0     =>    p3 > -p2
if(k1 <= 0 || p2 >= -k1 || p2+p3 <= 0)
    disp("Błędne parametry sterownika Astolfiego");
    return
end

%dynamika obiektu
Mc=Mp+2*Mk;
Ixx=0.5*Mk*Rk^2;
Izz=Mk*Rk^2/4;
Ic=Iz+2*Izz+2*Mk*L^2;

%parametry sterownika dynamicznego
kd=100;
Kd=[kd 0;
    0 kd];

%out=sim("projekt.slx");