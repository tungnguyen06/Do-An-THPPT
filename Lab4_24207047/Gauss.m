function x = Gauss(A, b)
%   Hàm giải hệ phương trình bằng phương pháp Gauss 
%   x = Gauss(A, b), Ax = b
arguments (Input)
    A double
    b double
end

arguments (Output)
    x double
end

    n = size(A, 1);
    for k = 1 : n - 1
        for i = k + 1 : n
            lambda = A(i,k) / A(k,k);
            for j = k + 1 : n
                A(i,j) = A(i,j) - lambda * A(k,j);
            end
            b(i) = b(i) - lambda * b(k);
        end
    end
    x(n,1) = b(n) / A(n,n);
    for k = n - 1 : -1 : 1
        S = b(k);
        for j = k + 1 : n
            S = S - A(k,j) * x(j);
        end 
        x(k,1) = S / A(k,k);
    end
end