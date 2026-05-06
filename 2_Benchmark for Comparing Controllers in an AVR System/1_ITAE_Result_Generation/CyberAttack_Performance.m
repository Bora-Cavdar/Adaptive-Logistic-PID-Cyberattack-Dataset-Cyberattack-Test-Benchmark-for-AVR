clc;
clearvars;
close all;

% -------------------------------------------------------------------------
% AVR Cyberattack Benchmark Simulation
% -------------------------------------------------------------------------
% This script runs the AVR cyberattack benchmark model for all attack
% scenarios defined in the Excel file. For each scenario, the attack
% parameters are assigned to the MATLAB workspace and the Simulink model is
% executed. The maximum ITAE value is then calculated and stored.
% -------------------------------------------------------------------------

% Read cyberattack benchmark scenarios from Excel file
data = readtable('CyberAttack_Benchmark_AVR.xlsx');

% Load AVR system parameters
AVR_Parameters;

% Define PID controller gains
Kp = 1.0386;
Ki = 0.6748;
Kd = 0.3808;

% Define Simulink model name and simulation time
modelName = 'AVR_PID_FDI_DoS_2024a';
simulationTime = 2;

% Load the Simulink model
load_system(modelName);

% Export Simulink outputs directly to the MATLAB workspace
set_param(modelName, 'ReturnWorkspaceOutputs', 'off');

% Get the number of cyberattack scenarios
numScenarios = height(data);

% Create an empty vector to store maximum ITAE values
ITAE_max_values = zeros(numScenarios, 1);

% Run the Simulink model for each cyberattack scenario
for i = 1:numScenarios

    % Assign scenario-specific cyberattack parameters
    SLP = data.SLP(i);
    FDI = data.FDI(i);
    DoS = data.DoS(i);

    % Run the Simulink model
    sim(modelName, simulationTime);

    % Store the maximum ITAE value for the current scenario
    ITAE_max_values(i) = max(ITAE);

end

% Create a result table
ITAE_table = table(data.ID, ITAE_max_values, ...
    'VariableNames', {'Scenario_ID', 'Max_ITAE'});

% Save the benchmark results to an Excel file
% writetable(ITAE_table, 'CyberAttack_ITAE_Results_AVR_PID.xlsx');

% Display completion message
disp('Cyberattack benchmark simulations have been completed successfully.');