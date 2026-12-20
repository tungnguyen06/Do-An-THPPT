function [x1, n] = daycung(fx, a, b, saiso)
    if fx(a) * fx(b) > 0
        error('Hàm số không đổi dấu tại hai đầu mút a và b.');
    end
    
    n = 0;
    x0 = a; % Giữ một đầu cố định hoặc dùng công thức dây cung cập nhật
    while (b - a) >= saiso
        % Công thức tính c (x1) theo dây cung
        x1 = (a * fx(b) - b * fx(a)) / (fx(b) - fx(a));
        n = n + 1;
    
        if abs(x1 - x0) < saiso && n > 1
            break;
        end
    
        if fx(a) * fx(x1) < 0
            b = x1;
        else
            a = x1;
        end
        x0 = x1;
    end
end