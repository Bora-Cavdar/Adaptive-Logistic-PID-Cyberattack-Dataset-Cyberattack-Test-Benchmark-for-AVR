% -------------------------------------------------------------------------
% AVR System Parameters
% -------------------------------------------------------------------------
% This file defines the nominal parameters of the Automatic Voltage
% Regulator (AVR) system used in the Simulink model.
%
% Parameters:
%   Ka, Ta : Amplifier gain and time constant
%   Ke, Te : Exciter gain and time constant
%   Kg, Tg : Generator gain and time constant
%   Ks, Ts : Sensor gain and time constant
% -------------------------------------------------------------------------

% Amplifier parameters
Ka = 10;
Ta = 0.1;

% Exciter parameters
Ke = 1;
Te = 0.4;

% Generator parameters
Kg = 1;
Tg = 1;

% Sensor parameters
Ks = 1;
Ts = 0.01;