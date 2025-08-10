%% HW2 Task1
%% Preparation
% Define parameters
q = 0.002;  % Value of q
epsilon = 0.8;  % Value of epsilon
f_values = 0.8:0.01:1.2;  % f ranges from 0.8 to 1.2 with a step of 0.01

% Initialize arrays to store solutions
x_values = zeros(size(f_values));  % Array to store the larger solution for x
tr_J_values = zeros(size(f_values));  % Array to store the values of tr(J)

% Loop to compute solutions and tr(J) for different values of f
for i = 1:length(f_values)
    f = f_values(i);  % Current value of f
    
    % Solve the first equation
    coeff = [1, (q + f - 1), -(q + q*f)];  % Coefficients of the equation
    roots_x = roots(coeff);  % Solve the equation for roots
    
    % Keep the larger solution
    x = max(roots_x);
    x_values(i) = x;  % Store x
    
    % Calculate tr(J)
    tr_J = (1 / epsilon) * ((-2*q*f*x / (q + x)^2) + (1 - 2*x)) - 1;
    tr_J_values(i) = tr_J;  % Store tr(J)
end

% Plotting
figure;

% Plot tr(J) as a function of f
plot(f_values, tr_J_values, 'LineWidth', 1.5);
xlabel('f');
ylabel('tr(J)');
title('tr(J) vs f');
grid on;



%% Case 1: f = 0.8
% Parameter definitions
q = 0.002;       % Parameter q
e = 0.8;     % Parameter epsilon (e)
f = 0.8;     % Parameter f

% Define the system of equations as a function handle
dynamics = @(t, y) [
    (((q - y(1)) / (q + y(1))) * f * y(2) + y(1) - y(1)^2)/e;  % dx/dt
    y(1) - y(2)                                          % dz/dt
];

% Set up initial conditions for x and z, each ranging from 1 to 5, with 25 combinations
initial_conditions = combvec(linspace(0.001, 0.5, 5), linspace(0.001, 0.5, 5))';

% Define the time span for integration
time_span = [0, 100];  % Choose a reasonable time span to observe behavior

% Prepare figure for plotting
figure;
hold on;

% Define x values for plotting
x = linspace(0.002, 0.5, 100); % Values of x ranging from 0.001 to 0.03

% z-nullcline: z = (x - x^2)(q + x) / (f(q - x)) in red ('r')
z_nullcline = (x.^2 - x) .* (q + x) ./ (f * (q - x));
plot(x, z_nullcline, 'r', 'LineWidth', 3);
hold on;

% x-nullcline: z = x in blue ('b')
x_nullcline = x; % z = x
plot(x, x_nullcline, 'b', 'LineWidth', 3);
hold on;
% Plot the direction field
[x, z] = meshgrid(0:0.02:0.5, 0:0.02:0.5);
xdot = (((q - x) ./ (q + x)) .* f .* z + x - x.^2) / e; % dx/dt
zdot = x - z; % dz/dt
L = sqrt(xdot.^2 + zdot.^2); % Normalize vector length
quiver(x, z, xdot./L, zdot./L, 0.5, 'k', 'LineWidth', 1); % Plot the direction field

% Loop through each initial condition pair
for i = 1:size(initial_conditions, 1)
    x0 = initial_conditions(i, 1);   % Initial value of x
    z0 = initial_conditions(i, 2);   % Initial value of z
    [t, y] = ode45(dynamics, time_span, [x0; z0]); % Solve the ODE system
    
    % Plot trajectories in the x-z phase space
    plot(y(:, 1), y(:, 2), 'LineWidth', 1); 
end

% Set axis labels and formatting
xlabel('x', 'FontSize', 14);
ylabel('z', 'FontSize', 14);
set(gca, 'FontSize', 16);
xlim([0 0.5]);                          
ylim([0 0.5]);

hold off;


%% Case 2/1: f = 0.97
% Parameter definitions
q = 0.002;       % Parameter q
e = 0.8;     % Parameter epsilon (e)
f = 0.97;     % Parameter f

% Define the system of equations as a function handle
dynamics = @(t, y) [
    (((q - y(1)) / (q + y(1))) * f * y(2) + y(1) - y(1)^2)/e;  % dx/dt
    y(1) - y(2)                                          % dz/dt
];

% Set up initial conditions for x and z, each ranging from 1 to 5, with 25 combinations
initial_conditions = combvec(linspace(0.001, 0.2, 5), linspace(0.001, 0.2, 5))';

% Define the time span for integration
time_span = [0, 100];  % Choose a reasonable time span to observe behavior

% Prepare figure for plotting
figure;
hold on;

% Define x values for plotting
x = linspace(0.002, 0.5, 100); % Values of x ranging from 0.001 to 0.03

% z-nullcline: z = (x - x^2)(q + x) / (f(q - x)) in red ('r')
z_nullcline = (x.^2 - x) .* (q + x) ./ (f * (q - x));
plot(x, z_nullcline, 'r', 'LineWidth', 3);
hold on;

% x-nullcline: z = x in blue ('b')
x_nullcline = x; % z = x
plot(x, x_nullcline, 'b', 'LineWidth', 3);
hold on;
% Plot the direction field
[x, z] = meshgrid(0:0.01:0.2, 0:0.01:0.2);
xdot = (((q - x) ./ (q + x)) .* f .* z + x - x.^2) / e; % dx/dt
zdot = x - z; % dz/dt
L = sqrt(xdot.^2 + zdot.^2); % Normalize vector length
quiver(x, z, xdot./L, zdot./L, 0.5, 'k', 'LineWidth', 1); % Plot the direction field

% Loop through each initial condition pair
for i = 1:size(initial_conditions, 1)
    x0 = initial_conditions(i, 1);   % Initial value of x
    z0 = initial_conditions(i, 2);   % Initial value of z
    [t, y] = ode45(dynamics, time_span, [x0; z0]); % Solve the ODE system
    
    % Plot trajectories in the x-z phase space
    plot(y(:, 1), y(:, 2), 'LineWidth', 1); 
end

% Set axis labels and formatting
xlabel('x', 'FontSize', 14);
ylabel('z', 'FontSize', 14);
set(gca, 'FontSize', 16);
xlim([0 0.2]);                          
ylim([0 0.2]);

hold off;

%% Case 2/2: f = 1.13

% Parameter definitions
q = 0.002;       % Parameter q
e = 0.8;     % Parameter epsilon (e)
f = 1.13;     % Parameter f

% Define the system of equations as a function handle
dynamics = @(t, y) [
    (((q - y(1)) / (q + y(1))) * f * y(2) + y(1) - y(1)^2)/e;  % dx/dt
    y(1) - y(2)                                          % dz/dt
];

% Set up initial conditions for x and z, each ranging from 1 to 5, with 25 combinations
initial_conditions = combvec(linspace(0.001, 0.1, 5), linspace(0.001, 0.1, 5))';

% Define the time span for integration
time_span = [0, 100];  % Choose a reasonable time span to observe behavior

% Prepare figure for plotting
figure;
hold on;

% Define x values for plotting
x = linspace(0.002, 0.1, 100); % Values of x ranging from 0.001 to 0.03

% z-nullcline: z = (x - x^2)(q + x) / (f(q - x)) in red ('r')
z_nullcline = (x.^2 - x) .* (q + x) ./ (f * (q - x));
plot(x, z_nullcline, 'r', 'LineWidth', 3);
hold on;

% x-nullcline: z = x in blue ('b')
x_nullcline = x; % z = x
plot(x, x_nullcline, 'b', 'LineWidth', 3);
hold on;
% Plot the direction field
[x, z] = meshgrid(0:0.005:0.1, 0:0.005:0.1);
xdot = (((q - x) ./ (q + x)) .* f .* z + x - x.^2) / e; % dx/dt
zdot = x - z; % dz/dt
L = sqrt(xdot.^2 + zdot.^2); % Normalize vector length
quiver(x, z, xdot./L, zdot./L, 0.5, 'k', 'LineWidth', 1); % Plot the direction field

% Loop through each initial condition pair
for i = 1:size(initial_conditions, 1)
    x0 = initial_conditions(i, 1);   % Initial value of x
    z0 = initial_conditions(i, 2);   % Initial value of z
    [t, y] = ode45(dynamics, time_span, [x0; z0]); % Solve the ODE system
    
    % Plot trajectories in the x-z phase space
    plot(y(:, 1), y(:, 2), 'LineWidth', 1); 
end

% Set axis labels and formatting
xlabel('x', 'FontSize', 14);
ylabel('z', 'FontSize', 14);
set(gca, 'FontSize', 16);
xlim([0 0.1]);                          
ylim([0 0.1]);

hold off;

%% Case 3

% Parameter definitions
q = 0.002;       % Parameter q
e = 0.8;     % Parameter epsilon (e)
f = 1.03;     % Parameter f

% Define the system of equations as a function handle
dynamics = @(t, y) [
    (((q - y(1)) / (q + y(1))) * f * y(2) + y(1) - y(1)^2)/e;  % dx/dt
    y(1) - y(2)                                          % dz/dt
];

% Set up initial conditions for x and z, each ranging from 1 to 5, with 25 combinations
initial_conditions = combvec(linspace(0.001, 0.15, 5), linspace(0.001, 0.15, 5))';

% Define the time span for integration
time_span = [0, 100];  % Choose a reasonable time span to observe behavior

% Prepare figure for plotting
figure;
hold on;


% Define x values for plotting
x = linspace(0.002, 0.15, 100); % Values of x ranging from 0.001 to 0.03

% z-nullcline: z = (x - x^2)(q + x) / (f(q - x)) in red ('r')
z_nullcline = (x.^2 - x) .* (q + x) ./ (f * (q - x));
plot(x, z_nullcline, 'r', 'LineWidth', 3);
hold on;

% x-nullcline: z = x in blue ('b')
x_nullcline = x; % z = x
plot(x, x_nullcline, 'b', 'LineWidth', 3);
hold on;
% Plot the direction field
[x, z] = meshgrid(0:0.007:0.15, 0:0.007:0.15);
xdot = (((q - x) ./ (q + x)) .* f .* z + x - x.^2) / e; % dx/dt
zdot = x - z; % dz/dt
L = sqrt(xdot.^2 + zdot.^2); % Normalize vector length
quiver(x, z, xdot./L, zdot./L, 0.5, 'k', 'LineWidth', 1); % Plot the direction field

% Loop through each initial condition pair
for i = 1:size(initial_conditions, 1)
    x0 = initial_conditions(i, 1);   % Initial value of x
    z0 = initial_conditions(i, 2);   % Initial value of z
    [t, y] = ode45(dynamics, time_span, [x0; z0]); % Solve the ODE system
    
    % Plot trajectories in the x-z phase space
    plot(y(:, 1), y(:, 2), 'LineWidth', 1); 
end

% Loop through each initial condition pair
for i = 1:size(initial_conditions, 1)
    x0 = initial_conditions(i, 1);   % Initial value of x
    z0 = initial_conditions(i, 2);   % Initial value of z
    [t, y] = ode45(dynamics, time_span, [x0; z0]); % Solve the ODE system
    
    % Plot trajectories in the x-z phase space
    plot(y(:, 1), y(:, 2), 'LineWidth', 1); 
end

% Set axis labels and formatting
xlabel('x', 'FontSize', 14);
ylabel('z', 'FontSize', 14);
set(gca, 'FontSize', 16);
xlim([0 0.15]);                          
ylim([0 0.15]);

hold off;


%% Case 4



% Parameter settings
q = 0.002;       % Parameter q
e = 0.8;         % Parameter epsilon (e)
f = 1.2;         % Parameter f

% Define the system of equations as a function handle
dynamics = @(t, y) [
    (((q - y(1)) / (q + y(1))) * f * y(2) + y(1) - y(1)^2)/e;  % dx/dt
    y(1) - y(2)                                                % dz/dt
];

% Set initial conditions for x and z in the x-z phase space
initial_conditions = combvec(linspace(0.001, 0.04, 5), linspace(0.001, 0.04, 5))';

% Define the time span for integration
time_span = [0, 100];  % Choose a suitable time span to observe behavior

% Prepare the figure
figure;
hold on;

% Define x values for plotting
x = linspace(0.002, 0.15, 100); % Values of x ranging from 0.001 to 0.03

% z-nullcline: z = (x - x^2)(q + x) / (f(q - x)) in red ('r')
z_nullcline = (x.^2 - x) .* (q + x) ./ (f * (q - x));
plot(x, z_nullcline, 'r', 'LineWidth', 3);
hold on;

% x-nullcline: z = x in blue ('b')
x_nullcline = x; % z = x
plot(x, x_nullcline, 'b', 'LineWidth', 3);
hold on;
% Plot the direction field
[x, z] = meshgrid(0:0.002:0.04, 0:0.002:0.04);
xdot = (((q - x) ./ (q + x)) .* f .* z + x - x.^2) / e; % dx/dt
zdot = x - z; % dz/dt
L = sqrt(xdot.^2 + zdot.^2); % Normalize vector length
quiver(x, z, xdot./L, zdot./L, 0.5, 'k', 'LineWidth', 1); % Plot the direction field


% Plot trajectories
for i = 1:size(initial_conditions, 1)
    x0 = initial_conditions(i, 1);   % Initial x value
    z0 = initial_conditions(i, 2);   % Initial z value
    [t, y] = ode45(dynamics, time_span, [x0; z0]); % Solve the ODE system
    
    % Plot the trajectories in the x-z phase space
    plot(y(:, 1), y(:, 2), 'LineWidth', 1); 
end

% Set axis labels and formatting
xlabel('x', 'FontSize', 14);
ylabel('z', 'FontSize', 14);
set(gca, 'FontSize', 16);
xlim([0 0.04]);                          
ylim([0 0.04]);

% Add a legend
hold off;