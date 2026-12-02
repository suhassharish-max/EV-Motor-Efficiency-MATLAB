%% MATLAB Script Development for EV Motor Efficiency Plots
% Internship Project - 1
% Model based on the uploaded project report.
%
% IMPORTANT MODEL LIMITATION:
% This is a simplified constant-power model. It assumes Pin = V*I and
% copper_loss = I^2*R with a fixed R. Therefore efficiency is constant
% across speed, while torque decreases as speed increases.
% It is an educational calculation, not a validated EV motor efficiency map.

clc;
clear;
close all;

fprintf('EV Motor Efficiency and Torque Plotter\n');
fprintf('--------------------------------------\n');

V  = input('Enter motor voltage (V): ');
I  = input('Enter motor current (A): ');
n1 = input('Enter initial motor speed (RPM): ');
n2 = input('Enter final motor speed (RPM): ');
R  = 0.001;  % Assumed winding resistance in ohms

% Validate user inputs
if any([V, I, n1, n2] < 0) || V == 0 || I == 0
    error('Voltage and current must be positive; speed values cannot be negative.');
end
if n1 <= 0 || n2 <= 0 || n2 <= n1
    error('Enter positive speeds, with final speed greater than initial speed.');
end

% Generate speed range
N = linspace(n1, n2, 100);

% Electrical power and simplified losses
P_in = V * I;
losses = (I^2) * R;
P_out = P_in - losses;

if P_out <= 0
    error('Calculated output power is not positive. Check input values and resistance.');
end

% Motor performance calculations
omega = (2*pi*N)/60;       % rad/s
torque = P_out ./ omega;   % N.m
efficiency = (P_out/P_in)*100;

% Display summary
fprintf('\\nInput Power  = %.2f W\\n', P_in);
fprintf('Losses       = %.2f W\\n', losses);
fprintf('Output Power = %.2f W\\n', P_out);
fprintf('Efficiency   = %.3f %%\\n', efficiency);

% Plot results
figure('Color','w','Name','EV Motor Performance');
subplot(2,1,1);
plot(N, efficiency*ones(size(N)), 'b', 'LineWidth', 2);
xlabel('Motor Speed (RPM)');
ylabel('Efficiency (%)');
title('Motor Efficiency vs Speed');
grid on;

subplot(2,1,2);
plot(N, torque, 'r', 'LineWidth', 2);
xlabel('Motor Speed (RPM)');
ylabel('Torque (N m)');
title('Torque vs Speed');
grid on;

% Save a high-resolution plot image in the current folder
exportgraphics(gcf, 'ev_motor_performance.png', 'Resolution', 200);
