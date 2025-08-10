%% Task 2
%% Case 1: keppa <= - ln( 1 - rho)

% Parameter definitions
rho = 2;       % Growth rate parameter of predators with respect to prey
kappa = 3;     % Carrying capacity of the environment for prey(We use kappa = 0.5, 3, 5 to get different dynamics)
delta = 0.75;    % Survival probability of predators

% Define the system of equations as a function handle
dynamics = @(s, y) [
    rho * y(1) * (1 - y(1) / kappa) - (1 - exp(-y(1))) * y(2);  % dn/ds
    (1 - exp(-y(1))) * y(2) - delta * y(2)                      % dp/ds
];

% Set up initial conditions for n and p, each ranging from 1 to 5, with 25 combinations
initial_conditions = combvec(linspace(1, 20, 5), linspace(1, 20, 5))';

% Define the time span for integration
time_span = [0, 50];  % Choose a reasonable time span to observe behavior

% Prepare figure for plotting
figure;
hold on;

% Loop through each initial condition pair
for i = 1:size(initial_conditions, 1)
    n0 = initial_conditions(i, 1);   % Initial value of n
    p0 = initial_conditions(i, 2);   % Initial value of p
    [s, y] = ode45(dynamics, time_span, [n0; p0]); % Solve the ODE system
    
    % Plot trajectories in the n-p phase space
    plot(y(:, 1), y(:, 2), 'LineWidth', 1); 
end

% Define the range for prey population
n_vals = 0:0.1:10;  

% Calculate values for the N-nullcline (relationship between predators P and prey N)
p_nullcline1 = rho * n_vals .* (1 - n_vals / kappa) ./ (1 - exp(-n_vals));

% Plot the N-nullcline curve
plot(n_vals, p_nullcline1, 'r', 'LineWidth', 2, 'DisplayName', 'N-nullcline') 
hold on   

% Plot the P-nullcline where predator population (P) is 0
plot(n_vals, zeros(size(n_vals)), 'b', 'LineWidth', 2, 'DisplayName', 'P-nullcline (p = 0)') 

n_rho = -log(1 - delta);
% Plot a vertical line at n = n_rho
plot([n_rho, n_rho], [0, 30], 'b', 'LineWidth', 2)



xlabel('Prey, n', 'FontSize', 14)    
ylabel('Predator, p', 'FontSize', 14)
set(gca, 'FontSize', 16)             
xlim([0 20])                          
ylim([0 20])   

hold off

%% Case 2:keppa > - ln( 1 - rho)

% Parameter definitions
rho = 0.5;       % Growth rate parameter of predators with respect to prey
kappa = 5;     % Carrying capacity of the environment for prey
delta = 0.75;    % Survival probability of predators

% Define the system of equations as a function handle
dynamics = @(s, y) [
    rho * y(1) * (1 - y(1) / kappa) - (1 - exp(-y(1))) * y(2);  % dn/ds
    (1 - exp(-y(1))) * y(2) - delta * y(2)                      % dp/ds
];

% Set up initial conditions for n and p, each ranging from 1 to 10, with 100 combinations
initial_conditions = combvec(linspace(1, 5, 5), linspace(1, 5, 5))';

% Define the time span for integration
time_span = [0, 100];  % Choose a reasonable time span to observe behavior

% Prepare figure for plotting
figure;
hold on;

% Loop through each initial condition pair
for i = 1:size(initial_conditions, 1)
    n0 = initial_conditions(i, 1);   % Initial value of n
    p0 = initial_conditions(i, 2);   % Initial value of p
    [s, y] = ode45(dynamics, time_span, [n0; p0]); % Solve the ODE system
    
    % Plot trajectories in the n-p phase space
    plot(y(:, 1), y(:, 2), 'LineWidth', 1); % Plot n vs p
end

% Define the range for prey population
n_vals = 0:0.1:10;  

% Calculate values for the N-nullcline (relationship between predators P and prey N)
p_nullcline1 = rho * n_vals .* (1 - n_vals / kappa) ./ (1 - exp(-n_vals));

% Plot the N-nullcline curve
plot(n_vals, p_nullcline1, 'r', 'LineWidth', 2, 'DisplayName', 'N-nullcline') 
hold on   

% Plot the P-nullcline where predator population (P) is 0
plot(n_vals, zeros(size(n_vals)), 'b', 'LineWidth', 2, 'DisplayName', 'P-nullcline (p = 0)') 

n_rho = -log(1 - delta);
% Plot a vertical line at n = n_rho
plot([n_rho, n_rho], [0, 30], 'b', 'LineWidth', 2)

xlabel('Prey, n', 'FontSize', 14)    
ylabel('Predator, p', 'FontSize', 14)
set(gca, 'FontSize', 16)             
xlim([0 5])                          
ylim([0 5])   

hold off


%% 2

% 定义初始参数
delta = 0.75;
rho = 0.5;
kappa_vals = linspace(0.1, 1, 20);
initial_n = 1;  % 初始条件
initial_p = 0.5;  % 初始条件
time_span = [0 100];

% 初始化存储
steady_n = [];
steady_p = [];
kappa_list = [];

for k = kappa_vals
    % 使用ODE求解n和p的稳态解
    [t, sol] = ode45(@(t, y) [rho*y(1)*(1 - y(1)/k) - (1 - exp(-y(1)))*y(2); ...
                               (1 - exp(-y(1)))*y(2) - delta*y(2)], time_span, [initial_n, initial_p]);
    % 提取稳态解
    n_final = sol(end, 1);
    p_final = sol(end, 2);
    
    % 存储数据
    steady_n = [steady_n; n_final];
    steady_p = [steady_p; p_final];
    kappa_list = [kappa_list; k];
end

% 绘制3D图
scatter3(steady_n, steady_p, kappa_list, 'filled');
xlabel('Prey Density (n)');
ylabel('Predator Density (p)');
zlabel('Carrying Capacity (\kappa)');
title('Stable Model Behavior for Various \kappa Values');
grid on;

%% 
% Specify the initial condition for n and p
n0 = 1;  % Initial value of n (prey)
p0 = 1;  % Initial value of p (predator)

% Parameter definitions
rho = 0.5;       % Growth rate parameter of predators with respect to prey
kappa = 5;     % Carrying capacity of the environment for prey(We use kappa = 0.5, 3, 5 to get different dynamics)
delta = 0.75;    % Survival probability of predators

% Define the time span for integration
time_span = [0, 500];  % Choose a reasonable time span to observe behavior


% Define the system of equations as a function handle
dynamics = @(s, y) [
    rho * y(1) * (1 - y(1) / kappa) - (1 - exp(-y(1))) * y(2);  % dn/ds
    (1 - exp(-y(1))) * y(2) - delta * y(2)                      % dp/ds
];


% Solve the ODE system with the chosen initial condition
[s, y] = ode45(dynamics, time_span, [n0; p0]);

% Extract predator values (p) over time s
p_values = y(:, 2);  % Predator population over time

% Plot p against s
figure;
plot(s, p_values, 'LineWidth', 2); 
xlabel('Time, s', 'FontSize', 14);
ylabel('Predator population, p', 'FontSize', 14);
title('Predator population (p) vs Time (s)', 'FontSize', 16);
set(gca, 'FontSize', 16);
xlim([0 max(s)]);
grid on;

%%
% 定义 k 的范围
k1 = linspace(0, 1.38, 100); % 0 < k < 1.38 的范围
k2 = linspace(1.38, 3.98, 100); % 1.38 < k < 3.98 的范围

% 定义 n 和 p 的计算公式
n1 = k1; % 对于 0 < k < 1.38，n = k
p1 = zeros(size(k1)); % p = 0

n2 = 1.38 * ones(size(k2)); % 对于 1.38 < k < 3.98，n = 1.38
p2 = 1 + (1.38^2) ./ k2; % p = 1 + 1.38^2 / k

% 创建三维图
figure;
plot3(n1, p1, k1, 'LineWidth', 2);
hold on;
plot3(n2, p2, k2, 'LineWidth', 2);
hold off;

% 添加标签
xlabel('n');
ylabel('p');
zlabel('kappa');
title('Stable Model Behaviour');
legend('0 < kappa < 1.38', '1.38 < kappa < 3.98');
grid on;