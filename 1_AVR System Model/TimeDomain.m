clc;
clearvars;
close all;

% -------------------------------------------------------------------------
% AVR System Simulation with PID Controller
% -------------------------------------------------------------------------
% This script runs the AVR Simulink model using predefined system parameters
% and PID controller gains. The simulation outputs are exported directly to
% the MATLAB Workspace through the To Workspace blocks in the Simulink model.
% -------------------------------------------------------------------------

% Load AVR system parameters
AVR_Parameters;

% Define PID controller gains
Kp = 1.0386;
Ki = 0.6748;
Kd = 0.3808;

% Define Simulink model name and simulation time
modelName = 'AVR_PID_2024a';
simulationTime = 2;

% Force the model to export simulation outputs directly to the workspace
set_param(modelName, 'ReturnWorkspaceOutputs', 'off');

% Run the Simulink model
sim(modelName, simulationTime);

% Plot terminal voltage response
figure;
plot(tout, yout, 'LineWidth', 1.8);

xlabel('Time (s)');
ylabel('Terminal Voltage (pu)');
title('AVR System Terminal Voltage Response');

ylim([0 1.2]);
grid on;
box on;

set(gcf, 'Color', 'w');
set(gca, 'FontSize', 12);