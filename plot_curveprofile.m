%% Plotting
% Curve Plotting
figure(2); clf; hold on; 

LineWidth = 2;

% Male and Female Pitch Circles in Female Global Coordinate System (O2X2Y2)
plot(X2_mcircle, Y2_mcircle, 'w--', 'DisplayName', 'Pitch Circle rM');
plot(X2_fcircle, Y2_fcircle, 'w--', 'DisplayName', 'Pitch Circle rF');

% Male Rotor Points and Curves in Female Global Coordinate System (O2X2Y2)
plot(X2_AmBm, Y2_AmBm, 'b', 'LineWidth',LineWidth,'DisplayName', 'AmBm');
plot(X2_BmCm, Y2_BmCm, 'b', 'LineWidth',LineWidth,'DisplayName', 'BmCm');
plot(X2_CmDm, Y2_CmDm, 'b', 'LineWidth',LineWidth,'DisplayName', 'CmDm');
plot(X2_AmHm, Y2_AmHm, 'b', 'LineWidth',LineWidth,'DisplayName', 'AmHm');
plot(X2_GmHm, Y2_GmHm, 'b', 'LineWidth',LineWidth,'DisplayName', 'GmHm');

plot(X2_Am_AmBm, Y2_Am_AmBm,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Am_AmBm, Y2_Am_AmBm,'Am');
plot(X2_Bm_AmBm, Y2_Bm_AmBm,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Bm_AmBm, Y2_Bm_AmBm,'Bm');
plot(X2_Cm_BmCm, Y2_Cm_BmCm,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Cm_BmCm, Y2_Cm_BmCm,'Cm');
plot(X2_Dm_CmDm, Y2_Dm_CmDm,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Dm_CmDm, Y2_Dm_CmDm,'Dm');
plot(X2_Hm_AmHm, Y2_Hm_AmHm,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Hm_AmHm, Y2_Hm_AmHm,'Hm');
plot(X2_Gm_GmHm, Y2_Gm_GmHm,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Gm_GmHm, Y2_Gm_GmHm,'Gm');

% Female Rotor Points and Curves in Global Female Coordinate System (O2X2Y2)
plot(X2_AfBf, Y2_AfBf, 'r', 'LineWidth',LineWidth,'DisplayName', 'AfBf');
plot(X2_BfCf, Y2_BfCf, 'r', 'LineWidth',LineWidth,'DisplayName', 'BfCf');
plot(X2_CfDf, Y2_CfDf, 'r', 'LineWidth',LineWidth,'DisplayName', 'CfDf');
plot(X2_AfHf, Y2_AfHf, 'r', 'LineWidth',LineWidth,'DisplayName', 'AfHf');
plot(X2_GfHf, Y2_GfHf, 'r', 'LineWidth',LineWidth,'DisplayName', 'GfHf');

plot(X2_Af_AfBf, Y2_Af_AfBf,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Af_AfBf, Y2_Af_AfBf,'Af');
plot(X2_Bf_AfBf, Y2_Bf_AfBf,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Bf_AfBf, Y2_Bf_AfBf,'Bf');
plot(X2_Cf_BfCf, Y2_Cf_BfCf,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Cf_BfCf, Y2_Cf_BfCf,'Cf');
plot(X2_Df_CfDf, Y2_Df_CfDf,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Df_CfDf, Y2_Df_CfDf,'Df');
plot(X2_Hf_AfHf, Y2_Hf_AfHf,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Hf_AfHf, Y2_Hf_AfHf,'Hf');
plot(X2_Gf_GfHf, Y2_Gf_GfHf,'.','MarkerSize',20, 'HandleVisibility', 'off'); text(X2_Gf_GfHf, Y2_Gf_GfHf,'Gf');

xlabel('X'); ylabel('Y');
grid on;
axis([-100 180 -140 140]); 
axis square;
legend; 
title('Curve in Segments')
hold off;