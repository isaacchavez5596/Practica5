clc; clear; close all;

tspan = [0 0.005];

x0 = [0 0]; 

[t, x] = ode45(@WS5, tspan, x0);

Vo = x(:,1);

figure;
plot(t, Vo, 'b-', 'LineWidth', 2);
title('Respuesta del Sistema (ODE45) a un Escalón Unitario');
xlabel('Tiempo (s)');
ylabel('Voltaje de Salida Vo (V)');
grid on;