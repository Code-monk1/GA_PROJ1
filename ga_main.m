clc
clear all

% SIMPLE VERSION - Pehle test karne ke liye

% Parameters
pop_size = 100;           % Population size
Max_Generations = 100;   % Iterations
cp = 0.7;               % Crossover probability
mu_p = 0.1;             % Mutation probability

% Problem parameters
no_of_variables = 2;
variable_string_lengths = [10 10];  % 10 bits for each variable
variable_maxs = [6 6];              % Max value
variable_mins = [0 0];              % Min value

fprintf('Starting Genetic Algorithm...\n');
fprintf('Population: %d, Generations: %d\n', pop_size, Max_Generations);
fprintf('Crossover: %.1f, Mutation: %.1f\n\n', cp, mu_p);

% Step 1: Generate initial population
ch_string_length = sum(variable_string_lengths);
for i = 1:pop_size
    population_inviduals(i,:) = pop_string(ch_string_length);
end

% Main loop
best_fit_history = zeros(1, Max_Generations);

for generation = 1:Max_Generations
    
    % Step 2: Evaluate fitness
    for i = 1:pop_size
        % Decode binary to real values
        variable_values(i,:) = string_substring(population_inviduals(i,:), ...
            variable_string_lengths, variable_maxs, variable_mins);
        
        % Calculate objective function
        obj_fun_val(i) = obj_fun(variable_values(i,:));
        
        % For minimization, fitness = -objective
        fit_val(i) = -obj_fun_val(i);
    end
    
    % Find best in current generation
    [best_fit, best_idx] = min(obj_fun_val);
    best_fit_history(generation) = best_fit;
    best_individual = variable_values(best_idx,:);
    
    % Display progress
    if mod(generation, 20) == 0
        fprintf('Generation %d: Best = %.4f\n', generation, best_fit);
    end
    
    % Step 3: Selection (Roulette wheel)
    total_fitness = sum(fit_val);
    probabilities = fit_val / total_fitness;
    cumulative_prob = cumsum(probabilities);
    
    % Select parents
    selected_indices = zeros(1, pop_size);
    for i = 1:pop_size
        r = rand;
        for j = 1:pop_size
            if r <= cumulative_prob(j)
                selected_indices(i) = j;
                break;
            end
        end
    end
    
    % Create mating pool
    mating_pool = population_inviduals(selected_indices, :);
    
    % Step 4: Crossover
    mating_pool = cross_over(mating_pool, cp);
    
    % Step 5: Mutation
    mating_pool = mutation_ga(mating_pool, mu_p);
    
    % New generation
    population_inviduals = mating_pool;
end

% Final results
fprintf('\n========== RESULTS ==========\n');
fprintf('Best value found: %.6f\n', best_fit);
fprintf('Best solution: x1 = %.4f, x2 = %.4f\n', best_individual(1), best_individual(2));
fprintf('Theoretical optimum: 0 at (3,2)\n');

% Plot convergence
figure;
plot(1:Max_Generations, best_fit_history, 'b-', 'LineWidth', 2);
xlabel('Generation');
ylabel('Best Objective Value');
title('GA Convergence');
grid on;