clc;
clearvars;
close all;

% -------------------------------------------------------------------------
% ITAE Comparison for A-LogPID and PID Controllers
% -------------------------------------------------------------------------
% This script reads ITAE benchmark results for A-LogPID and PID controllers,
% computes basic statistical metrics, prints them to the command window,
% and generates histogram and boxplot comparisons.
% -------------------------------------------------------------------------

% Read benchmark result files
dataLogPID = readtable('CyberAttack_ITAE_Results_LogPID.xlsx');
dataPID = readtable('CyberAttack_ITAE_Results_PID.xlsx');

% Extract ITAE values
ITAE_LogPID = dataLogPID.Max_ITAE;
ITAE_PID = dataPID.Max_ITAE;

% Compute statistical metrics for A-LogPID
mean_LogPID = mean(ITAE_LogPID);
std_LogPID = std(ITAE_LogPID);
median_LogPID = median(ITAE_LogPID);
min_LogPID = min(ITAE_LogPID);
max_LogPID = max(ITAE_LogPID);

% Compute statistical metrics for PID
mean_PID = mean(ITAE_PID);
std_PID = std(ITAE_PID);
median_PID = median(ITAE_PID);
min_PID = min(ITAE_PID);
max_PID = max(ITAE_PID);

% Display statistical results in the command window
fprintf('ITAE Statistics - A-LogPID\n');
fprintf('Mean           : %.4f\n', mean_LogPID);
fprintf('Standard Dev.  : %.4f\n', std_LogPID);
fprintf('Median         : %.4f\n', median_LogPID);
fprintf('Minimum        : %.4f\n', min_LogPID);
fprintf('Maximum        : %.4f\n', max_LogPID);

fprintf('\nITAE Statistics - PID\n');
fprintf('Mean           : %.4f\n', mean_PID);
fprintf('Standard Dev.  : %.4f\n', std_PID);
fprintf('Median         : %.4f\n', median_PID);
fprintf('Minimum        : %.4f\n', min_PID);
fprintf('Maximum        : %.4f\n', max_PID);

% Create a summary table
statsTable = table( ...
    [mean_LogPID; mean_PID], ...
    [std_LogPID; std_PID], ...
    [median_LogPID; median_PID], ...
    [min_LogPID; min_PID], ...
    [max_LogPID; max_PID], ...
    'VariableNames', {'Mean', 'Std', 'Median', 'Min', 'Max'}, ...
    'RowNames', {'A_LogPID', 'PID'});

disp(' ');
disp('Summary Statistics Table:');
disp(statsTable);

% Histogram for A-LogPID
figure;
set(gcf, 'Position', [100, 100, 600, 400], 'Color', 'w');
histogram(ITAE_LogPID, 30, ...
    'FaceAlpha', 0.7, ...
    'FaceColor', [0 0.4470 0.7410], ...
    'EdgeColor', 'black');

xlabel('ITAE');
ylabel('Number of Scenarios');
title('Histogram of ITAE Values for A-LogPID');
legend('A-LogPID', 'Location', 'best');
grid on;
box on;
set(gca, 'FontSize', 12, 'LineWidth', 1);

% saveas(gcf, 'Histogram_LogPID.eps', 'epsc');

% Histogram for PID
figure;
set(gcf, 'Position', [100, 100, 600, 400], 'Color', 'w');
histogram(ITAE_PID, 30, ...
    'FaceAlpha', 0.7, ...
    'FaceColor', [0.8500 0.3250 0.0980], ...
    'EdgeColor', 'black');

xlabel('ITAE');
ylabel('Number of Scenarios');
title('Histogram of ITAE Values for PID');
legend('PID', 'Location', 'best');
grid on;
box on;
set(gca, 'FontSize', 12, 'LineWidth', 1);

% saveas(gcf, 'Histogram_PID.eps', 'epsc');

% Boxplot comparison
figure;
set(gcf, 'Position', [100, 100, 600, 400], 'Color', 'w');
boxplot([ITAE_LogPID, ITAE_PID], {'A-LogPID', 'PID'});
ylabel('ITAE');
title('Boxplot Comparison of ITAE Values');
grid on;
box on;
set(gca, 'FontSize', 12, 'LineWidth', 1);

% Increase box line thickness
h = findobj(gca, 'Tag', 'Box');
for k = 1:length(h)
    set(h(k), 'LineWidth', 1.5);
end

% saveas(gcf, 'BoxPlot_LogPID_PID.eps', 'epsc');

% Optional: save summary statistics
% writetable(statsTable, 'ITAE_Summary_Statistics.xlsx', 'WriteRowNames', true);
% save('ITAE_Comparison.mat', 'statsTable', 'ITAE_LogPID', 'ITAE_PID');