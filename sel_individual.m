function [ind_index, p_no] = sel_individual(p_fit)
% Selection using roulette wheel
% Input: p_fit - cumulative probabilities
% Output: ind_index - selected indices

n = length(p_fit);
for i = 1:n
    a = rand;  % Random number
    p_no(i) = a;
    
    if a <= p_fit(1)
        ind_index(i) = 1;
    else
        for j = 1:n-1
            if (a >= p_fit(j) && a <= p_fit(j+1))
                ind_index(i) = j+1;
                break;
            end
        end
    end
end
end