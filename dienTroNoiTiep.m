function R_td = dienTroNoiTiep(danhSachR)
% Khai báo và kiểm tra đầu vào
% Hàm trả về điện trở tương đương của N điện trở nối tiếp
% Cách dùng: R_td = dienTroNoiTiep(danhSachR)
arguments (Input)
    danhSachR (1,:) double {mustBeNumeric, mustBePositive} 
    % (1,:) nghĩa là đầu vào là một mảng hàng chứa các số dương (giá trị điện trở không thể âm)
end

% Khai báo đầu ra
arguments (Output)
    R_td double
end

% Tính điện trở tương đương bằng cách cộng tổng các phần tử trong mảng
R_td = sum(danhSachR);
end