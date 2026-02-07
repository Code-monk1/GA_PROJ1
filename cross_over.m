function [mat_pool] = cross_over(mat_pool, cp)
% Single-point crossover
% Input: mat_pool - population matrix
%        cp - crossover probability

[pop_size, chr_length] = size(mat_pool);

for i = 1:2:pop_size-1
    if rand <= cp
        cross_point = int32(1 + (chr_length-1) * rand);
        
        % Swap segments from crossover point
        temp = mat_pool(i, cross_point:end);
        mat_pool(i, cross_point:end) = mat_pool(i+1, cross_point:end);
        mat_pool(i+1, cross_point:end) = temp;
    end
end
end