
L = 2e-3;          % Inductancia (H)
R = 10;            % Resistencia (Ohm)
C = 10e-6;         % Capacitancia (F)
Vin = 32;          % Voltaje de entrada (V)
f = 100e3;         % Frecuencia PWM (Hz)
duty = 0.4;        % Ciclo de trabajo (40%)


x0 = [0; 0];        
tspan = [0 0.001];    


[t, x] = ode45(@(t,x) buck_converter(t, x, L, R, C, Vin, f, duty), tspan, x0);


iL = x(:,1);    % Corriente del inductor
Vc = x(:,2);    % Voltaje del condensador


clc; clear; close all;

L = 2e-3;
R = 10;
C = 10e-6;
Vin = 32;
f = 100e3;
duty = 0.4;

x0 = [0; 0];
tspan = [0 0.002];

[t, x] = ode45(@(t,x) buck_converter(t, x, L, R, C, Vin, f, duty), tspan, x0);

iL = x(:,1);
Vc = x(:,2);

T = 1/f;
pwm = double(mod(t, T) < duty*T);

figure;
plot(t, iL, 'b', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('i_L (A)');
title('Corriente del Inductor');
grid on;

figure;
plot(t, Vc, 'r', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('V_C (V)');
title('Voltaje del Condensador');
grid on;

