function [x1, n] = tieptuyen(fx, a, b, saiso)
    % Tính đạo hàm bậc 1 của fx bằng symbolic nếu cần, 
    % hoặc truyền trực tiếp. Ở đây ta dùng tính đạo hàm xấp xỉ hoặc symbolic.
    % Chọn x0 thuộc [a, b] sao cho f(x0)*f''(x0) > 0. 
    % Ta chọn mút có f cùng dấu với đạo hàm cấp 2, đơn giản có thể bắt đầu từ b hoặc nghiệm gần đúng.
    
    syms x_sym;
    % Chuyển đổi fx sang symbolic derivative nếu fx là handle function
    % Cách tổng quát cho function handle: tính đạo hàm bằng sai phân trung tâm hoặc dùng syms

    f_sym = fx(x_sym);
    df_sym = diff(f_sym, x_sym);

    f_num = matlabFunction(f_sym);
    df_num = matlabFunction(df_sym, 'Vars', x_sym);
    
    % Chọn x0 ban đầu (thường là b nếu f(b)*f''(b) > 0, hoặc thử nghiệm)
    x0 = b; 
    if f_num(x0) * subs(diff(f_sym, x_sym, 2), x_sym, x0) < 0
        x0 = a;
    end
    
    n = 0;
    max_iter = 1000;
    
    while n < max_iter
        df_val = df_num(x0);
        if df_val == 0
            error('Đạo hàm bằng 0 tại điểm lặp.');
        end
    
        x1 = x0 - f_num(x0) / df_val;
        n = n + 1;
    
        if abs(x1 - x0) < saiso
            return;
        end
    
        x0 = x1;
    end
end