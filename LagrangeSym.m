function P = LagrangeSym(xa, ya)
%LAGRANGESYM Tìm biểu thức đa thức nội suy Lagrange sử dụng syms
%   Cách dùng: P = LagrangeSym(xa, ya)
arguments (Input)
    xa
    ya
end
arguments (Output)
    P
end
syms x;
n = length(xa);
P = 0;

for i = 1:n
    L = 1;
    for j = 1:n
        if i ~= j
            L = L * (x - xa(j)) / (xa(i) - xa(j));
        end
    end
    P = P + ya(i) * L;
end

% Thu gọn biểu thức đa thức
P = expand(P);
end