function [ind_string] = pop_string(string_length)
% Generates random binary string
% Input: string_length - length of binary string
% Output: ind_string - random binary string

for i = 1:string_length
    if rand > 0.5
        ind_string(i) = 1;
    else
        ind_string(i) = 0;
    end
end
end
