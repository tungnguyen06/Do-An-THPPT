function [c, n] = chiadoi(fx, a, b, saiso)
    % Kiểm tra điều kiện khoảng phân li nghiệm
    if fx(a) * fx(b) > 0
        error('Hàm số không đổi dấu tại hai đầu mút a và b.');
    end
    
    n = 0;
    while (b - a) >= saiso
        c = (a + b) / 2;
        n = n + 1;
    
        if fx(c) == 0
            break; % Tìm được nghiệm chính xác
        elseif fx(a) * fx(c) < 0
            b = c;
        else
            a = c;
        end
    end
end