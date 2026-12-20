function P = NewtonSym(xa, ya)
%NEWTONSYM Tìm biểu thức đa thức nội suy Newton sử dụng syms
%   Cách dùng: P = NewtonSym(xa, ya)
arguments (Input)
    xa 
    ya 
end
arguments (Output)
    P 
end
syms x;
da = DividedDifference(xa, ya);
n = length(xa);

P = da(1);
product_term = 1;
for i = 1:n-1
    product_term = product_term * (x - xa(i));
    P = P + da(i+1) * product_term;
end

% Thu gọn biểu thức đa thức
P = expand(P);
end