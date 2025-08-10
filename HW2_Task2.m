%% Task2
%% Case 1: B = 2
% Parameter settings
A = 10; 
B = 2;

% Define the dynamical system equations
% y(1) = u, y(2) = w
dynamics = @(t, y) [
    A - y(1) - (4*y(1)*y(2)/(1+y(1)^2)); 
    B*y(1)*(1 - y(2)/(1+y(1)^2))
];

% Time interval
time_span = [0, 20];

% Initial condition set: Set several initial values in the u-w plane
initial_conditions = combvec(linspace(0.1, 3, 5), linspace(0.1, 10, 5))';

figure;
hold on;

% Plot the nullcline
% w-nullcline: w = 1 + u^2
u_vals = linspace(0.1, 3, 200);
w_nullcline = 1 + u_vals.^2;
plot(u_vals, w_nullcline, 'b', 'LineWidth', 3);
hold on;

% u-nullcline: w = ((A - u)*(1+u^2)) / (4u), u > 0
u_vals_pos = u_vals(u_vals>0);
u_nullcline = ((A - u_vals_pos).*(1+u_vals_pos.^2))./(4*u_vals_pos);
plot(u_vals_pos, u_nullcline, 'r', 'LineWidth', 3);
hold on;

% Plot the direction field
[u_grid, w_grid] = meshgrid(linspace(0,3,20), linspace(0,10,20));
u_dot = A - u_grid - (4.*u_grid.*w_grid./(1+u_grid.^2));
w_dot = B*u_grid.*(1 - w_grid./(1+u_grid.^2));
L = sqrt(u_dot.^2 + w_dot.^2);
quiver(u_grid, w_grid, u_dot./L, w_dot./L, 0.5, 'k', 'LineWidth', 1);

% Simulate with initial conditions
for i = 1:size(initial_conditions, 1)
    u0 = initial_conditions(i, 1);
    w0 = initial_conditions(i, 2);
    [t, y] = ode45(dynamics, time_span, [u0; w0]);
    plot(y(:,1), y(:,2), 'LineWidth', 1);
end

xlabel('u', 'FontSize', 14);
ylabel('w', 'FontSize', 14);
set(gca, 'FontSize', 16);
xlim([0 3]);                          
ylim([0 10]);
hold off;

%% Case 2: B = 3.5
% Parameter settings
A = 10; 
B = 3.5;  % Increase B from 3 to 3.5

% Define the dynamical system equations
% y(1) = u, y(2) = w
dynamics = @(t, y) [
    A - y(1) - (4*y(1)*y(2)/(1+y(1)^2)); 
    B*y(1)*(1 - y(2)/(1+y(1)^2))
];

% Time interval
time_span = [0, 20];

% Initial condition set
initial_conditions = combvec(linspace(0.1, 3, 5), linspace(0.1, 10, 5))';

figure;
hold on;

% Plot the nullcline
% w-nullcline: w = 1 + u^2
u_vals = linspace(0.1, 3, 200);
w_nullcline = 1 + u_vals.^2;
plot(u_vals, w_nullcline, 'b', 'LineWidth', 3);
hold on;

% u-nullcline: w = ((A - u)*(1+u^2)) / (4u), u > 0
u_vals_pos = u_vals(u_vals>0);
u_nullcline = ((A - u_vals_pos).*(1+u_vals_pos.^2))./(4*u_vals_pos);
plot(u_vals_pos, u_nullcline, 'r', 'LineWidth', 3);
hold on;

% Plot the direction field
[u_grid, w_grid] = meshgrid(linspace(0,3,20), linspace(0,10,20));
u_dot = A - u_grid - (4.*u_grid.*w_grid./(1+u_grid.^2));
w_dot = B*u_grid.*(1 - w_grid./(1+u_grid.^2));
L = sqrt(u_dot.^2 + w_dot.^2);
quiver(u_grid, w_grid, u_dot./L, w_dot./L, 0.5, 'k', 'LineWidth', 1);

% Simulate with initial conditions
for i = 1:size(initial_conditions, 1)
    u0 = initial_conditions(i, 1);
    w0 = initial_conditions(i, 2);
    [t, y] = ode45(dynamics, time_span, [u0; w0]);
    plot(y(:,1), y(:,2), 'LineWidth', 1);
end

xlabel('u', 'FontSize', 14);
ylabel('w', 'FontSize', 14);
set(gca, 'FontSize', 16);
xlim([0 3]);                          
ylim([0 10]);
hold off;

%% Case 3: B = 4
% Parameter settings
A = 10; 
B = 4;  % Further increase B to 4

% Define the dynamical system equations
% y(1) = u, y(2) = w
dynamics = @(t, y) [
    A - y(1) - (4*y(1)*y(2)/(1+y(1)^2)); 
    B*y(1)*(1 - y(2)/(1+y(1)^2))
];

% Time interval
time_span = [0, 20];

% Initial condition set
initial_conditions = combvec(linspace(0.1, 3, 5), linspace(0.1, 10, 5))';

figure;
hold on;

% Plot the nullcline
% w-nullcline: w = 1 + u^2
u_vals = linspace(0.1, 3, 200);
w_nullcline = 1 + u_vals.^2;
plot(u_vals, w_nullcline, 'b', 'LineWidth', 3);
hold on;

% u-nullcline: w = ((A - u)*(1+u^2)) / (4u), u > 0
u_vals_pos = u_vals(u_vals>0);
u_nullcline = ((A - u_vals_pos).*(1+u_vals_pos.^2))./(4*u_vals_pos);
plot(u_vals_pos, u_nullcline, 'r', 'LineWidth', 3);
hold on;

% Plot the direction field
[u_grid, w_grid] = meshgrid(linspace(0,3,20), linspace(0,10,20));
u_dot = A - u_grid - (4.*u_grid.*w_grid./(1+u_grid.^2));
w_dot = B*u_grid.*(1 - w_grid./(1+u_grid.^2));
L = sqrt(u_dot.^2 + w_dot.^2);
quiver(u_grid, w_grid, u_dot./L, w_dot./L, 0.5, 'k', 'LineWidth', 1);

% Simulate with initial conditions
for i = 1:size(initial_conditions, 1)
    u0 = initial_conditions(i, 1);
    w0 = initial_conditions(i, 2);
    [t, y] = ode45(dynamics, time_span, [u0; w0]);
    plot(y(:,1), y(:,2), 'LineWidth', 1);
end

xlabel('u', 'FontSize', 14);
ylabel('w', 'FontSize', 14);
set(gca, 'FontSize', 16);
xlim([0 3]);                          
ylim([0 10]);
hold off;