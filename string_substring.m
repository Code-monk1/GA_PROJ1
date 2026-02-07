function [sub_string] = string_substring(Full_string, sep_array, x_max, x_min)
% Decodes multiple variables from binary string

% Calculate start and end indices
st_mat(1) = 1;
for i = 2:length(sep_array)
    st_mat(i) = sep_array(i-1) + st_mat(i-1);
end

end_mat(1) = sep_array(1);
for i = 2:length(sep_array)
    end_mat(i) = sep_array(i) + end_mat(i-1);
end

% Decode each variable
for i = 1:length(sep_array)
    s_val = Full_string(st_mat(i):end_mat(i));
    nb = length(s_val);
    int_sub_string = decode_individual(s_val);
    sub_string(:,i) = x_min(i) + (int_sub_string * (x_max(i)-x_min(i)))/((2^nb)-1);
end
end