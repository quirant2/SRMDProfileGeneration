%% Pitch Circle - Male (1) and Female (2)
theta = linspace(0, 2*pi, 100);

% Circle 1 around o1 (Radius rM)
x1_mcircle = rM * cos(theta);
y1_mcircle = rM * sin(theta);

% Circle 2 around o2 (Radius rF)
x2_fcircle = rF * cos(theta);
y2_fcircle = rF * sin(theta);

%% Circular Arc AmBm and the Circular Arc AfBf
t_AB = linspace(-beta1,beta2,n);

x1_AmBm = rM + r*cos(t_AB);
y1_AmBm = -r*sin(t_AB);

x2_AfBf = rF - r*cos(t_AB);
y2_AfBf = -r*sin(t_AB);

%% Circular Arc BmCm and Convex-Concave Curve BfCf
r2 = ( r^2 + 2*r*rM*cos(beta2) ) / ( 2*r - 2*rM*sin(e2) + 2*rM*cos(beta2) );
b2 = sqrt( r2^2 + rM^2 - 2*r2*rM*sin(e2) );
beta3 = acos( (rM^2 + b2^2 - (r2 - r)^2) / (2*rM*b2) );

find_tc = @(tc_guess) match_r5(tc_guess, r5_desired, i, k, A, r2, b2, rM, r2tip, beta3);

tc_guess = beta2 + 0.1;
tc = fzero(find_tc, tc_guess);

t_BC = linspace(beta2,tc,n);
x1_BmCm = b2*cos(beta3) + r2*cos(t_BC);
y1_BmCm = b2*sin(beta3) - r2*sin(t_BC);

phi1_BC = asin( (b2 / rM) * sin(t_BC + beta3) ) - t_BC;
x2_BfCf = -b2*cos(k*phi1_BC - beta3) - r2*cos(k*phi1_BC + t_BC) + A*cos(i*phi1_BC);
y2_BfCf = -b2*sin(k*phi1_BC - beta3) - r2*sin(k*phi1_BC + t_BC) + A*sin(i*phi1_BC);

x1y1_BmCm = [x1_BmCm; y1_BmCm];
x2y2_BfCf = [x2_BfCf; y2_BfCf];

%% Circular Arc CfDf and Concave Curve CmDm
% phi1 at tc (Eq. 110)
phi1_Cf = asin( (b2 / rM) * sin(tc + beta3) ) - tc;

% Coordinates of Cf (Eq. 111)
x2_Cf = -b2*cos(k*phi1_Cf - beta3) - r2*cos(k*phi1_Cf + tc) + A*cos(i*phi1_Cf);
y2_Cf = -b2*sin(k*phi1_Cf - beta3) - r2*sin(k*phi1_Cf + tc) + A*sin(i*phi1_Cf);

% Geometric Values
b10 = sqrt( x2_Cf^2 + y2_Cf^2 ); % (Eq. 116)
beta14 = atan( y2_Cf / x2_Cf ); % (Eq. 117)
beta13 = atan(-cot( tc + k*phi1_Cf )); % ( Eq. 115)
gamma = pi/2 - abs( beta13 - beta14 );
r5 = ( -r2tip^2 + b10^2 ) / ( 2*b10*cos(gamma) - 2*r2tip ); % (Eq. 120)
b5 = r2tip - r5; % (Eq. 118)

beta4 = acos( ( b10^2 + b5^2 - r5^2 ) / ( 2*b10*b5 ) ); % (Eq. 121)

beta16 = beta4 + gamma;
beta15 = abs(beta14) + beta4;
beta5 = beta15 / i;

t_CfDf = linspace(-beta15,beta16-beta15,n);
x2_P5 = b5*cos(beta15);
y2_P5 = -b5*sin(beta15);
x2_CfDf = b5*cos(beta15) + r5*cos(t_CfDf);
y2_CfDf = -b5*sin(beta15) + r5*sin(t_CfDf);

% t_CmDm = beta14:t_step:beta14+beta16; % From Appendix B Eq. 126
t_CmDm = t_CfDf; % t_CmDm should equal t_CfDf because we are creating envelope of CfDf so range should match

phi1_CD = (1/i) * ( asin( (-b5/rF) * sin( t_CmDm + beta15 ) ) + t_CmDm );
x1_CmDm = -b5*cos( k*phi1_CD + beta15 ) - r5*cos( k*phi1_CD - t_CmDm ) + A*cos(phi1_CD);
y1_CmDm = -b5*sin( k*phi1_CD + beta15 ) - r5*sin( k*phi1_CD - t_CmDm ) + A*sin(phi1_CD);

%% Circular Arc AmHm and Concave Curve AfHf
b3 = sqrt( (r - r3)^2 +rM^2 - 2*(r - r3)*rM*cos(pi - beta1) ); % (Eq. 131)
beta6 = ( (r - r3)/b3 ) * sin(beta1);

% Iteration for th
find_th = @(th_guess) match_th(th_guess, bS, rS, i, k, A, r3, rM, beta6, b3);

th_guess = beta1 + 0.2; % 0.2 is arbitrary factor adjusted to ensure real numbers for iteration
th = fzero(find_th, th_guess);

t_AmHm = linspace(beta1,th,n); 
t_AfHf = t_AmHm;

x1_AmHm = b3*cos(beta6) + r3*cos(t_AmHm);
y1_AmHm = b3*sin(beta6) + r3*sin(t_AmHm);

phi1_AH = asin( (b3/rM)*sin( beta6 - t_AfHf ) ) + t_AfHf;
x2_AfHf = -b3*cos( k*phi1_AH - beta6 ) - r3*cos( k*phi1_AH - t_AfHf ) + A*cos( i*phi1_AH );
y2_AfHf = -b3*sin( k*phi1_AH - beta6 ) - r3*sin( k*phi1_AH - t_AfHf ) + A*sin( i*phi1_AH );

%% Circular Arc GfHf and Convex Curve GmHm
x2_Hf = x2_AfHf(end);
y2_Hf = y2_AfHf(end);
phi1_Hf = asin( (b3/rM)*sin( beta6 - th ) ) + th;

beta7 = atan( y2_Hf/x2_Hf );
beta8 = atan( -cot( k*phi1_Hf - th ) );

b4 = sqrt( (x2_Hf)^2 + (y2_Hf)^2 );

beta9 = acos( (b4^2 + bS^2 - rS^2) / ( 2*b4*bS ) ); % Eq. 144

find_tg = @(tg_guess) match_tg(tg_guess, r1, e1, rS, bS, i, k, A, rF, rM, beta7, beta9);

tg_guess = -65*(pi/180);
tg = fminsearch(find_tg, tg_guess);

t_GfHf = linspace(-pi/2 + beta8,tg,n);
t_GmHm = t_GfHf;

x2_GfHf = bS*cos( beta9 + beta7 ) + rS*cos( t_GfHf );
y2_GfHf = bS*sin( beta9 + beta7 ) + rS*sin( t_GfHf );

phi1_GH = 1/i * ( asin( (bS/rF)*sin( beta9 + beta7 - t_GmHm ) ) + t_GmHm );
x1_GmHm = -bS*cos( k*phi1_GH - beta9 - beta7 ) - rS*cos( k*phi1_GH - t_GmHm ) + A*cos(phi1_GH);
y1_GmHm = -bS*sin( k*phi1_GH - beta9 - beta7 ) - rS*sin( k*phi1_GH - t_GmHm ) + A*sin(phi1_GH);

%% Circular Arc FmGm and Convex Curve FfGf


%% Functions
function error = match_r5(tc, r5_desired, i, k, A, r2, b2, rM, r2tip, beta3)
    % phi1 at tc (Eq. 110)
    phi1_Cf = asin( (b2 / rM) * sin(tc + beta3) ) - tc;

    % Coordinates of Cf (Eq. 111)
    x2_Cf = -b2*cos(k*phi1_Cf - beta3) - r2*cos(k*phi1_Cf + tc) + A*cos(i*phi1_Cf);
    y2_Cf = -b2*sin(k*phi1_Cf - beta3) - r2*sin(k*phi1_Cf + tc) + A*sin(i*phi1_Cf);

    % Geometric Values
    b10 = sqrt( x2_Cf^2 + y2_Cf^2 ); % (Eq. 116)
    beta14 = atan2(y2_Cf,x2_Cf); % (Eq. 117)
    alpha = tc + k*phi1_Cf;
    beta13 = atan2( -cos(alpha),sin(alpha) ); % ( Eq. 115)
    gamma = pi/2 - abs( beta13 - beta14 );
    
    r5_calc = ( -r2tip^2 + b10^2 ) / ( 2*b10*cos(gamma) - 2*r2tip ); % (Eq. 120)
    
    error = r5_calc - r5_desired;
end

function error = match_th(th, bS_desired, rS, i, k, A, r3, rM, beta6, b3)    
    % Find phi1 at th guess
    phi1_Hf = asin( (b3/rM)*sin( beta6 - th ) ) + th;
    
    % Find Hf coordinates at th guess
    x2_Hf = -b3*cos( k*phi1_Hf - beta6 ) - r3*cos( k*phi1_Hf - th ) + A*cos( i*phi1_Hf );
    y2_Hf = -b3*sin( k*phi1_Hf - beta6 ) - r3*sin( k*phi1_Hf - th ) + A*sin( i*phi1_Hf );
    
    % Geometric Parameters at th guess
    b4 = sqrt( x2_Hf^2 + y2_Hf^2 );
    beta7 = atan2(y2_Hf,x2_Hf);
    alpha = k*phi1_Hf - th;
    beta8 = atan2( -cos(alpha),sin(alpha) );
    
    % Check the resulting bS from the triangle formed by O2, Hf, and arc center
    bS_calc = sqrt( b4^2 + rS^2 - 2*b4*rS*cos( pi/2 + beta8 - beta7 ) );
    
    % Return the difference between calculated bS and the known/desired bS
    error = bS_calc - bS_desired;
end

function err = match_tg(tg, r1_desired, e1_desired, rS, bS, i, k, A, rF, rM, beta7, beta9)
    % Derivatives and Equations from GmHm used to find FmGm (specifically Gm)
    phi1_Gm = ( 1/i )*( asin( (bS/rF)*sin( beta9 + beta7 - tg ) ) + tg );
    
    dp_dt  = ( -bS*cos( beta9 + beta7 - tg ) + rF*cos( i*phi1_Gm - tg ) ) / ( i*rF*cos( i*phi1_Gm - tg ));
    dp2_dt = 1/( rF*i*cos( i*phi1_Gm - tg ) ) * ( -bS*sin( beta9 + beta7 - tg ) + rF*i^2*sin( i*phi1_Gm - tg )*dp_dt^2 - ...
             2*rF*i*sin( i*phi1_Gm - tg )*dp_dt + rF*sin( i*phi1_Gm - tg ) );
    dx_dt  = bS*k*sin( k*phi1_Gm - beta9 - beta7 )*dp_dt + rS*k*sin( k*phi1_Gm - tg )*dp_dt - rS*sin( k*phi1_Gm - tg ) - A*sin(phi1_Gm)*dp_dt;
    dx2_dt = bS*k^2*cos( k*phi1_Gm - beta9 - beta7 )*dp_dt^2 + bS*k*sin( k*phi1_Gm - beta9 - beta7 )*dp2_dt + ...
             rS*k^2*cos( k*phi1_Gm - tg )*dp_dt^2 - rS*k*cos( k*phi1_Gm - tg)*dp_dt + rS*k*sin( k*phi1_Gm - tg )*dp2_dt - ...
             rS*k*cos( k*phi1_Gm - tg)*dp_dt + rS*cos( k*phi1_Gm - tg ) - A*cos(phi1_Gm)*dp_dt^2 - A*sin(phi1_Gm)*dp2_dt;
    dy_dt  = -bS*k*cos( k*phi1_Gm - beta9 - beta7 )*dp_dt - rS*k*cos( k*phi1_Gm - tg )*dp_dt + rS*cos( k*phi1_Gm - tg ) + A*cos(phi1_Gm)*dp_dt;
    dy2_dt = bS*k^2*sin( k*phi1_Gm - beta9 - beta7 )*dp_dt^2 - bS*k*cos( k*phi1_Gm - beta9 - beta7 )*dp2_dt + ...
             rS*k^2*sin( k*phi1_Gm - tg )*dp_dt^2 - rS*k*sin( k*phi1_Gm - tg )*dp_dt - rS*k*cos( k*phi1_Gm - tg )*dp2_dt - ...
             rS*k*sin( k*phi1_Gm - tg )*dp_dt + rS*sin( k*phi1_Gm - tg ) - A*sin(phi1_Gm)*dp_dt^2 + A*cos(phi1_Gm)*dp2_dt;
    
    % Coordinates of Gm using Equations from GmHm
    x1_Gm = -bS*cos( k*phi1_Gm - beta9 - beta7 ) - rS*cos( k*phi1_Gm - tg ) + A*cos(phi1_Gm);
    y1_Gm = -bS*sin( k*phi1_Gm - beta9 - beta7 ) - rS*sin( k*phi1_Gm - tg ) + A*sin(phi1_Gm);

    % Using Radius of Curvature Formula to find P1
    x1_P1 = x1_Gm - ( ( dy_dt * ( dx_dt^2 + dy_dt^2 ) ) / ( ( dx_dt*dy2_dt ) - ( dy_dt*dx2_dt ) ) );
    y1_P1 = y1_Gm + ( ( dx_dt * ( dx_dt^2 + dy_dt^2 ) ) / ( ( dx_dt*dy2_dt ) - ( dy_dt*dx2_dt ) ) );

    % Geometric Parameters
    b1 = sqrt( x1_P1^2 + y1_P1^2 );
    % beta10 = atan2(y1_P1,x1_P1);

    r1_calc = ( dx_dt^2 + dy_dt^2 )^(3/2) / abs( ( dx_dt*dy2_dt ) - ( dy_dt*dx2_dt ) );
    e1_calc = pi/2 - acos( ( r1_calc^2 + rM^2 - b1^2 ) / ( 2*r1_calc*rM ) );
    
    err_r1 = ( r1_calc - r1_desired )/r1_desired;
    err_e1 = ( e1_calc - e1_desired )/e1_desired;
    err = err_r1^2 + err_e1^2;
    
    fprintf('%12s %12s %12s %12s %12s %12s\n', 'tg', 'err_r1', 'err_e1', 'err', 'r1_calc', 'e1_calc');

    fprintf('%12.4f %12.4f %12.4f %12.4f %12.4f %12.4f\n', tg*180/pi, err_r1, err_e1, err, r1_calc, e1_calc*180/pi);
end


