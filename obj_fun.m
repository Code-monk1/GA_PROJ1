function [obj_val] = obj_fun(X)
% Objective function - Himmelblau Function
% Minimize f(x1, x2) = (x1^2 + x2 - 11)^2 + (x1 + x2^2 - 7)^2

x1 = X(1);
x2 = X(2);

obj_val = (x1^2 + x2 - 11)^2 + (x1 + x2^2 - 7)^2;
end