%% Curve Validation
% Female Rotor 
for i = 2:length(X2Y2_F)
    dx_f = X2Y2_F(1,i) - X2Y2_F(1,i-1);
    dy_f = X2Y2_F(2,i) - X2Y2_F(2,i-1);
    
    angle_f(i-1) = atan2d(dy_f, dx_f);
    t_f(i-1) = (i-2); 
end

% Male Rotor 
for i = 2:length(X2Y2_M)
    dx_m = X2Y2_M(1,i) - X2Y2_M(1,i-1);
    dy_m = X2Y2_M(2,i) - X2Y2_M(2,i-1);
    
    angle_m(i-1) = atan2d(dy_m, dx_m);
    t_m(i-1) = (i-2); 
end

t_CD = flip(t_CfDf);
t = [t_AB, t_BC, t_CD];

figure(1); 
plot(t);

% %% Parametric Velocity (dx/dt and dy/dt) Validation
% % Female Rotor dx/dt and dy/dt
% for i = 2:length(X2Y2_F)
%     dx_f = X2Y2_F(1,i) - X2Y2_F(1,i-1);
%     dy_f = X2Y2_F(2,i) - X2Y2_F(2,i-1);
% 
%     dxf_dt(i-1) = dx_f / dt;
%     dyf_dt(i-1) = dy_f / dt;
%     t_f(i-1) = (i-2) * dt; 
% end
% 
% % Male Rotor dx/dt and dy/dt
% for i = 2:length(X2Y2_M)
%     dx_m = X2Y2_M(1,i) - X2Y2_M(1,i-1);
%     dy_m = X2Y2_M(2,i) - X2Y2_M(2,i-1);
% 
%     dxm_dt(i-1) = dx_m / dt;
%     dym_dt(i-1) = dy_m / dt;
%     t_m(i-1) = (i-2) * dt; 
% end

% Curve Validation - dy/dx
figure(4); 
subplot(2, 2, 1); 
plot(t_f, angle_f, 'LineWidth', 1.5); grid on;
xlabel('t'); ylabel('dy/dx (Degrees)');
title('Female Rotor');

subplot(2, 2, 2); 
plot(t_m, angle_m, 'LineWidth', 1.5); grid on;
xlabel('t'); ylabel('dy/dx (Degrees)');
title('Male Rotor');

% % Curve Validation - dx/dt and dy/dt
% % Female Rotor Plot
% subplot(2, 2, 3); hold on;
% plot(t_f, dxf_dt, 'DisplayName', 'dx/dt');
% plot(t_f, dyf_dt, 'DisplayName', 'dy/dt');
% grid on;
% xlabel('t');
% title('Female Rotor');
% legend;
% hold off;
% 
% % Male Rotor Plot
% subplot(2, 2, 4); hold on;
% plot(t_m, dxm_dt, 'DisplayName', 'dx/dt');
% plot(t_m, dym_dt, 'DisplayName', 'dy/dt');
% grid on;
% xlabel('t');
% title('Male Rotor');
% legend;
% hold off;