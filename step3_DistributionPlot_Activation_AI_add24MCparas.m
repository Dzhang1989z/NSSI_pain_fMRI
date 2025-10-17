clear all; clc; close all;

%%
load('Tvalue_Sensory_NSSI_FrontInsula.mat');
load('Tvalue_Emotional_NSSI_FrontInsula.mat');

Tvalue_Sensory_NSSI = Tvalue_Sensory;
Tvalue_Emotional_NSSI = Tvalue_Emotional;

load('Tvalue_Sensory_HC_FrontInsula.mat');
load('Tvalue_Emotional_HC_FrontInsula.mat');

Tvalue_Sensory_HC = Tvalue_Sensory;
Tvalue_Emotional_HC = Tvalue_Emotional;

%% 画概率分布曲线
A = Tvalue_Sensory_HC;
B = Tvalue_Emotional_HC;
C = Tvalue_Sensory_NSSI;
D = Tvalue_Emotional_NSSI;

%%
% 1
% x1 和 x2 是两个向量
x1 = Tvalue_Sensory_HC;     % 示例数据：标准正态分布
x2 = Tvalue_Emotional_HC; % 示例数据：均值偏移的正态分布

% 设置统一的核密度估计范围
xmin = min([x1, x2]);
xmax = max([x1, x2]);
xgrid = linspace(xmin, xmax, 1000);  % 统一横轴

% 使用核密度估计（KDE）计算两个 PDF
[f1, xi1] = ksdensity(x1, xgrid);
[f2, xi2] = ksdensity(x2, xgrid);

% 计算 Overlap Coefficient
OVL = trapz(xgrid, min(f1, f2))

% 2
% x1 和 x2 是两个向量
x1 = Tvalue_Sensory_NSSI;     % 示例数据：标准正态分布
x2 = Tvalue_Emotional_NSSI; % 示例数据：均值偏移的正态分布

% 设置统一的核密度估计范围
xmin = min([x1, x2]);
xmax = max([x1, x2]);
xgrid = linspace(xmin, xmax, 1000);  % 统一横轴

% 使用核密度估计（KDE）计算两个 PDF
[f1, xi1] = ksdensity(x1, xgrid);
[f2, xi2] = ksdensity(x2, xgrid);

% 计算 Overlap Coefficient
OVL = trapz(xgrid, min(f1, f2))



% 

% 核密度估计
[xA, fA] = ksdensity(A);
[xB, fB] = ksdensity(B);
[xC, fC] = ksdensity(C);
[xD, fD] = ksdensity(D);


% 绘图
figure;

% 图形修饰
% A: HC - Sensory Pain（深红，实线）
plot(fA, xA, 'Color', [0.6 0.6 1], 'LineWidth', 2, 'LineStyle', '-'); hold on;
% B: HC - Emotional Pain（浅红，实线）
plot(fB, xB, 'Color',  [0 0 0.8], 'LineWidth', 2, 'LineStyle', '-');
% C: NSSI - Sensory Pain（深蓝，虚线）
plot(fC, xC, 'Color', [1 0.6 0.6], 'LineWidth', 2, 'LineStyle', '-');
% D: NSSI - Emotional Pain（浅蓝，虚线）
plot(fD, xD, 'Color',[0.8 0 0], 'LineWidth', 2, 'LineStyle', '-');

fill(fA, xA,  [0.6 0.6 1], 'FaceAlpha', 0.2, 'EdgeColor', 'none');  % HC蓝
fill(fB, xB,[0 0 0.8] , 'FaceAlpha', 0.2, 'EdgeColor', 'none');
fill(fC, xC, [1 0.6 0.6], 'FaceAlpha', 0.2, 'EdgeColor', 'none');  % NSSI红
fill(fD, xD, [0.8 0 0], 'FaceAlpha', 0.2, 'EdgeColor', 'none');

xlim([-5, 5]);
hold off;

% 图形修饰
legend({'HC - Sensory Pain', 'HC - Emotional Pain', ...
        'NSSI - Sensory Pain', 'NSSI - Emotional Pain'}, ...
        'Location', 'Best');

xlabel('The voxel-wise t value', 'FontWeight','bold')    
ylabel('Probability Density', 'FontWeight','bold');
grid on;

ax = gca;
ax.Box = 'off';
ax.LineWidth = 1.2;
set(gca, 'TickDir', 'out');
