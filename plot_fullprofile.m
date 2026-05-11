% Full Curve Plotting
figure(3); hold on; 
plot(X2_mcircle, Y2_mcircle, 'w--', 'DisplayName', 'Pitch Circle rM');
plot(X2_fcircle, Y2_fcircle, 'w--', 'DisplayName', 'Pitch Circle rF');
plot(X2Y2_M(1,:), X2Y2_M(2,:), 'b', 'LineWidth',LineWidth,'DisplayName', 'Male Rotor');
plot(X2Y2_F(1,:), X2Y2_F(2,:), 'r', 'LineWidth',LineWidth,'DisplayName', 'Female Rotor');

plot(X2_AmBm(1), Y2_AmBm(1),'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_AmBm(1), Y2_AmBm(1),'Am');
plot(X2_BmCm(1), Y2_BmCm(1),'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_BmCm(1), Y2_BmCm(1),'Bm');
plot(X2_BmCm(end), Y2_BmCm(end),'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_BmCm(end), Y1_BmCm(end),'Cm');
plot(X2_CmDm(end), Y2_CmDm(end),'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_CmDm(end), Y2_CmDm(end),'Cm 2');
plot(X2_CmDm(1), Y2_CmDm(1),'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_CmDm(1), Y2_CmDm(1),'Dm');

plot(X2_AfBf(1), Y2_AfBf(1),'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_AfBf(1), Y2_AfBf(1),'Af');
plot(X2_BfCf(1), Y2_BfCf(1),'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_BfCf(1), Y2_BfCf(1),'Bf');
plot(X2_BfCf(end), Y2_BfCf(end),'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_BfCf(end), Y2_BfCf(end),'Cf');
plot(X2_CfDf(1), Y2_CfDf(1),'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_CfDf(1), Y2_CfDf(1),'Df');

xlabel('X'); ylabel('Y');
grid on;
axis([-100 180 -140 140]); 
axis square;
legend; 
title('Full Curve (No Segments)')
hold off;