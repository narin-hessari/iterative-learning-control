clc
clear all
close all;

%% Continuous system
M1=0.75;
M2=0.3;
K=162; % Used to be 142 in the datasheet
B=1.5; % Used to be 2.2 in the datasheet

A=[0 1 0 0;-K/M1 -(B+6.95)/M1 K/M1 B/M1;0 0 0 1;K/M2 B/M2 -K/M2 -B/M2]
B=[0;1.1/M1;0;0]
C=[0 0 1 0]
D=[0]

sys_ss = ss(A,B,C,D)
sys_tf = tf(sys_ss)
eig_A = eig(A)
poles_sys_tf = pole(sys_tf)
zeros_sys_tf = zero(sys_tf)

% Step Response
figure
step(sys_ss)
%% Discrete system
sys_d = c2d(sys_ss,0.01,'zoh')

A_d=sys_d.A
B_d=sys_d.B
C_d=sys_d.C
D_d=sys_d.D
tf_d=tf(sys_d)

% Step Response
figure
step(sys_d)

eig_A_d = eig(A_d)
poles_sys_d_tf = pole(sys_d)
zeros_sys_d_tf = zero(sys_d)
%% Bode plot
% The Bode plot of a discrete-time system includes a vertical line marking the Nyquist frequency of the system.
bode(sys_ss,'r',sys_d,'b--')

%% Comparison plots
data=load('Impulse_Tunned.mat');
input = data.Impulse_Tunned.Y(2).Data;
simulation = data.Impulse_Tunned.Y(3).Data;
experiment = data.Impulse_Tunned.Y(5).Data;

data2=load('Impulse_Actual.mat');
datasheet = data2.Impulse_Actual.Y(3).Data;

figure;
plot(input, 'DisplayName', 'Input',linewidth=1);
hold on
plot(experiment, 'DisplayName', 'Experiment',linewidth=1);
hold on
plot(simulation, 'DisplayName', 'Simulation (with tuned parameters)', linewidth=1);
hold on
plot(datasheet, 'DisplayName', 'Simulation (with datasheet params)',linewidth=1);

legend;
xlabel('Time (s)');
ylabel('X (cm)');
title('System Output Comparison for Cart 2');
xlim([0 3500])
%% Phase 2
input = out.Reference;
estimated = out.Estimated;
error = out.Error;
% error = input - estimated;
% error = abs(error);

figure; 
plot(error, 'DisplayName', 'Error', 'LineWidth', 1);
hold on
plot(input, 'DisplayName', 'Reference', 'LineWidth', 1);
hold on
plot(estimated, 'DisplayName', 'Estimated', 'LineWidth', 1);

title('PID Simulation Near Natural Frequency', 'FontSize', 16);
xlabel('Time (s)', 'FontSize', 14);
ylabel('Cart 2 Position (cm)', 'FontSize', 14);
grid on;
legend;

%% Phase 4-Simulation
input = Reference;
estimated = Estimated;
error = Error;

figure; 
plot(input, 'DisplayName', 'Reference', 'LineWidth', 1);
hold on
plot(estimated, 'DisplayName', 'Estimated', 'LineWidth', 1);

title('Pure ILC Simulation with Sine Disturbance', 'FontSize', 16);
xlabel('Time (s)', 'FontSize', 14);
ylabel('Cart 2 Position (cm)', 'FontSize', 14);
grid on;
legend;

%% Phase 4-Hardware
data=load('Pure-ILC.mat');
input = data.ILC.Y(4).Data;
experiment = data.ILC.Y(5).Data;

figure;
plot(input, 'DisplayName', 'Input',linewidth=1);
hold on
plot(experiment, 'DisplayName', 'Experiment',linewidth=1);

legend('FontSize', 14);
xlabel('Time (s)', 'FontSize', 16);
ylabel('Cart 2 Position (cm)', 'FontSize', 16);
title('Pure ILC Hardware', 'FontSize', 18);
grid on;
xlim([0 370000])
%xlim([300000 370000])

%% Phase 5-plugin simulation
input = out.Reference;
estimated = out.Estimated;

figure; 
plot(input, 'DisplayName', 'Reference', 'LineWidth', 1);
hold on
plot(estimated, 'DisplayName', 'Estimated', 'LineWidth', 1);

title('Plugin ILC Simulation without Disturbance', 'FontSize', 18);
xlabel('Time (s)', 'FontSize', 16);
ylabel('Cart 2 Position (cm)', 'FontSize', 16);
grid on;
legend('FontSize', 14);
%xlim([0 100])
xlim([4900 5000])

%% Phase 5-cascade simulation
input = out.Reference1;
estimated = out.Estimated1;

figure; 
plot(input, 'DisplayName', 'Reference', 'LineWidth', 1);
hold on
plot(estimated, 'DisplayName', 'Estimated', 'LineWidth', 1);

title('Cascade Simulation with Step Disturbance', 'FontSize', 18);
xlabel('Time (s)', 'FontSize', 16);
ylabel('Cart 2 Position (cm)', 'FontSize', 16);
grid on;
legend('FontSize', 14);
xlim([0 150])
%xlim([4900 5000])
%% Phase 5-Hardware Cascade
data=load('SineDisturbance(Cascade).mat');
input = data.SineDisturbance_Cascade_.Y(5).Data;
estimated = data.SineDisturbance_Cascade_.Y(4).Data;

figure;
plot(input, 'DisplayName', 'Input',linewidth=1);
hold on
plot(estimated, 'DisplayName', 'Experiment',linewidth=1);

legend('FontSize', 14);
xlabel('Time (s)', 'FontSize', 16);
ylabel('Cart 2 Position (cm)', 'FontSize', 16);
title('Hardware Cascade without Disturbance', 'FontSize', 18);
grid on;
xlim([160000 220000])

%% Phase 5-Hardware Plugin
data=load('Plugin with and without disturbance.mat');
input = data.Plugin_with_and_without_disturbance.Y(5).Data;
estimated = data.Plugin_with_and_without_disturbance.Y(4).Data;

figure;
plot(input, 'DisplayName', 'Input',linewidth=1);
hold on
plot(estimated, 'DisplayName', 'Experiment',linewidth=1);

legend('FontSize', 14);
xlabel('Time (s)', 'FontSize', 16);
ylabel('Cart 2 Position (cm)', 'FontSize', 16);
title('Hardware Plugin with Disturbance', 'FontSize', 18);
grid on;
%xlim([160000 220000])