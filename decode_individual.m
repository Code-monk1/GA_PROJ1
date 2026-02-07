function [ind_value] = decode_individual(x)
% Converts binary string to decimal number
% Input: x - binary string (0s and 1s)
% Output: ind_value - decimal value

string_length = length(x);
for i = 1:string_length
    m(i) = 2^(string_length - i);
end
ind_value = sum(x .* m);
end

