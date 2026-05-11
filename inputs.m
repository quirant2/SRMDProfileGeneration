%% Input Parameters
% Temporary inputs (for now)
r = 30;              % radius of AB from P (most likely should not be an input)
H = 2.5;             % distance between pitch circle and female tip
r5_desired = 2;      % desired radius of CfDf from P5
beta1 = 10*(pi/180); % Angle for AB
beta2 = 20*(pi/180); % Angle for AB

tg = -60*(pi/180);   % Angle for GH; to find this need FG curve

% Case Parameters
A = 100; % Distance between rotor centers
z1 = 4; z2 = 6; % Male Lobes / Female Flutes
i = z1 / z2; k = 1 + i; % rotor ratios
rF = A / k; rM = A - rF; % Male and Female Pitch Circle Radius
n = 100; % Angle Step Size (arbitrary)
phi1 = 0*(pi/180); % Male Angle of Rotation

r2tip = rF + H; % female tip radius

% Patent Parameters
e1 = 20*(pi/180);          % GB2092676A - 4.121-122
e2 = 30*(pi/180);          % GB2092676A - 5.35-36
r1 = 1.6*rM*sin(e1);       % GB2092676A - 4.122-124
r2 = 1.4*rM*sin(e2);       % GB2092676A - 5.36-38
rS = 0.05*A;               % GB2092676A - 5.6-7
r3 = 0.05*A;               % GB2092676A - 5.21-23
bS = rF*sqrt( cos(e1) );   % GB2092676A - 5.8-10


