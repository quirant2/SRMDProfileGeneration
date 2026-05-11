%% Local to Global
% Pitch circle
X2_mcircle = A - x1_mcircle;
Y2_mcircle = y1_mcircle;
X2_fcircle = x2_fcircle;
Y2_fcircle = y2_fcircle;

[X1_AmBm,Y1_AmBm] = ml_to_mg(x1_AmBm,y1_AmBm,phi1);
[X2_AfBf,Y2_AfBf] = fl_to_fg(x2_AfBf,y2_AfBf,phi1,i);

[X1_BmCm,Y1_BmCm] = ml_to_mg(x1_BmCm,y1_BmCm,phi1);
[X2_BfCf,Y2_BfCf] = fl_to_fg(x2_BfCf,y2_BfCf,phi1,i);

[X1_CmDm,Y1_CmDm] = ml_to_mg(x1_CmDm,y1_CmDm,phi1);
[X2_CfDf,Y2_CfDf] = fl_to_fg(x2_CfDf,y2_CfDf,phi1,i);

[X1_AmHm,Y1_AmHm] = ml_to_mg(x1_AmHm,y1_AmHm,phi1);
[X2_AfHf,Y2_AfHf] = fl_to_fg(x2_AfHf,y2_AfHf,phi1,i);

[X1_GmHm,Y1_GmHm] = ml_to_mg(x1_GmHm,y1_GmHm,phi1);
[X2_GfHf,Y2_GfHf] = fl_to_fg(x2_GfHf,y2_GfHf,phi1,i);

%% Transform X1 to X2 - X2 is true coordinate system (center at 0,0)
[X2_AmBm,Y2_AmBm] = mg_to_fg(A,X1_AmBm,Y1_AmBm);
[X2_BmCm,Y2_BmCm] = mg_to_fg(A,X1_BmCm,Y1_BmCm);
[X2_CmDm,Y2_CmDm] = mg_to_fg(A,X1_CmDm,Y1_CmDm);
[X2_AmHm,Y2_AmHm] = mg_to_fg(A,X1_AmHm,Y1_AmHm);
[X2_GmHm,Y2_GmHm] = mg_to_fg(A,X1_GmHm,Y1_GmHm);

X2_CmDm = flip(X2_CmDm);
Y2_CmDm = flip(Y2_CmDm);

X2_CfDf = flip(X2_CfDf);
Y2_CfDf = flip(Y2_CfDf);

X2_M = [X2_AmBm, X2_BmCm(2:end), X2_CmDm(2:end)];
Y2_M = [Y2_AmBm, Y2_BmCm(2:end), Y2_CmDm(2:end)];

X2_F = [X2_AfBf, X2_BfCf(2:end), X2_CfDf(2:end)];
Y2_F = [Y2_AfBf, Y2_BfCf(2:end), Y2_CfDf(2:end)];

X2Y2_M = [X2_M; Y2_M];
X2Y2_F = [X2_F; Y2_F];

%% Curve Endpoints
% AmBm and AfBf
X2_Am_AmBm = X2_AmBm(1);
Y2_Am_AmBm = Y2_AmBm(1);
X2_Bm_AmBm = X2_AmBm(end);
Y2_Bm_AmBm = Y2_AmBm(end);

X2_Af_AfBf = X2_AfBf(1);
Y2_Af_AfBf = Y2_AfBf(1);
X2_Bf_AfBf = X2_AfBf(end);
Y2_Bf_AfBf = Y2_AfBf(end);

% BmCm and BfCf
X2_Bm_BmCm = X2_BmCm(1);
Y2_Bm_BmCm = Y2_BmCm(1);
X2_Cm_BmCm = X2_BmCm(end);
Y2_Cm_BmCm = Y2_BmCm(end);

X2_Bf_BfCf = X2_BfCf(1);
Y2_Bf_BfCf = Y2_BfCf(1);
X2_Cf_BfCf = X2_BfCf(end);
Y2_Cf_BfCf = Y2_BfCf(end);

% CmDm and CfDf
X2_Cm_CmDm = X2_CmDm(1);
Y2_Cm_CmDm = Y2_CmDm(1);
X2_Dm_CmDm = X2_CmDm(end);
Y2_Dm_CmDm = Y2_CmDm(end);

X2_Cf_CfCf = X2_CfDf(1);
Y2_Cf_CfCf = Y2_CfDf(1);
X2_Df_CfDf = X2_CfDf(end);
Y2_Df_CfDf = Y2_CfDf(end);

% AmHm and AfHf
X2_Am_AmHm = X2_AmHm(1);
Y2_Am_AmHm = Y2_AmHm(1);
X2_Hm_AmHm = X2_AmHm(end);
Y2_Hm_AmHm = Y2_AmHm(end);

X2_Af_AfHf = X2_AfHf(1);
Y2_Af_AfHf = Y2_AfHf(1);
X2_Hf_AfHf = X2_AfHf(end);
Y2_Hf_AfHf = Y2_AfHf(end);

% GmHm and GfHf
X2_Hm_GmHm = X2_GmHm(1);
Y2_Hm_GmHm = Y2_GmHm(1);
X2_Gm_GmHm = X2_GmHm(end);
Y2_Gm_GmHm = Y2_GmHm(end);

X2_Hf_GfHf = X2_GfHf(1);
Y2_Hf_GfHf = Y2_GfHf(1);
X2_Gf_GfHf = X2_GfHf(end);
Y2_Gf_GfHf = Y2_GfHf(end);

%% Transform Functions
function [X1,Y1] = ml_to_mg(x1,y1,phi1)
    X1 = x1*cos(phi1) + y1*sin(phi1);
    Y1 = -x1*sin(phi1) + y1*cos(phi1);
end

function [X2,Y2] = fl_to_fg(x2,y2,phi1,i)
    X2 = x2*cos(i*phi1) + y2*sin(i*phi1);
    Y2 = -x2*sin(i*phi1) + y2*cos(i*phi1);
end

function [X2,Y2] = mg_to_fg(A,X1,Y1)
    X2 = A - X1;
    Y2 = Y1; 
end