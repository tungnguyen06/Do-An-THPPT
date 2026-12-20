function [L, U] = LUdec_Crout(A)
% Phân tích ma trận A thành L và U theo thuật toán Doolittle / Crout
% A = L * U với U có đường chéo chính bằng 1.
% USAGE: [L, U] = LUdec_Crout(A)

arguments (Input)
    A double
end
arguments (Output)
    L double
    U double
end

    [n, m] = size(A);
    if n ~= m
        error('Ma trận A phải là ma trận vuông.');
    end
    
    L = zeros(n);
    U = eye(n); % Ma trận đơn vị (đường chéo U bằng 1)
    
    for i = 1:n
        % Tính các phần tử cho ma trận L (cột i)
        for k = i:n
            L(k,i) = A(k,i) - L(k,1:i-1) * U(1:i-1,i);
        end
    
        % Kiểm tra điều kiện suy biến
        if L(i,i) == 0
            error('Phân tích LU không thành công do xuất hiện phần tử chéo bằng 0.');
        end
    
        % Tính các phần tử cho ma trận U (hàng i)
        for k = i+1:n
            U(i,k) = (A(i,k) - L(i,1:i-1) * U(1:i-1,k)) / L(i,i);
        end
    end
end