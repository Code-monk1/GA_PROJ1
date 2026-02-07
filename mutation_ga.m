function [mat_pool] = mutation_ga(mat_pool, mu_prob)
% Bit-flip mutation
% Input: mat_pool - population
%        mu_prob - mutation probability

[pop_size, ch_length] = size(mat_pool);

for i = 1:pop_size
    for j = 1:ch_length
        if rand <= mu_prob
            % Flip the bit
            if mat_pool(i,j) == 1
                mat_pool(i,j) = 0;
            else
                mat_pool(i,j) = 1;
            end
        end
    end
end
end