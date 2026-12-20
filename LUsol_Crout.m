function x = LUsol_Crout(L, U, b)
% Giải hệ phương trình A*x = b thông qua phân tích A = L*U
% Bước 1: Giải L*y = b (Thế tiến - Forward Substitution)
% Bước 2: Giải U*x = y (Thế ngược - Backward Substitution)
% USAGE: x = LUsol_Crout(L, U, b)

arguments (Input)
    L double
    U double
    b double
end
arguments (Output)
    x double
end

    if size(b, 2) > 1; b = b'; end
    n = length(b);
    y = zeros(n, 1);
    x = zeros(n, 1);
    
    % Bước 1: Thế tiến giải L * y = b
    for i = 1:n
        y(i) = (b(i) - L(i, 1:i-1) * y(1:i-1)) / L(i,i);
    end
    
    % Bước 2: Thế ngược giải U * x = y
    for i = n:-1:1
        x(i) = (y(i) - U(i, i+1:n) * x(i+1:n)) / U(i,i);
    end
end