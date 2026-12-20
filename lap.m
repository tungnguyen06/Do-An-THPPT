function [x1, n] = lap(fx, fp, a, b, saiso)
    % Chọn xấp xỉ ban đầu x0 là trung điểm của khoảng [a, b]
    x0 = (a + b) / 2;
    n = 0;
    max_iter = 1000; % Giới hạn số lần lặp tránh lặp vô hạn
    
    while n < max_iter
        x1 = fp(x0);
        n = n + 1;
    
        % Kiểm tra điều kiện dừng
        if abs(x1 - x0) < saiso
            return;
        end
    
        x0 = x1;
    end
    warning('Đạt số lần lặp tối đa mà chưa thỏa mãn sai số.');
end