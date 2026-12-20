function [a1, a0, r2] = HoiQuyTuyenTinh(x, y)
% Hàm tìm mô hình hồi quy tuyến tính (y = aa0 + a1*x)
% Trả về hệ số a0, a1 và hệ số tương quan 𝑟^2
% Cách dùng: [a1, a0, r2] = HoiQuyTuyenTinh(x, y)
% Đảm bảo x và y là vector cùng kích thước
n = length(x);
sum_x = sum(x);
sum_y = sum(y);
sum_xy = sum(x .* y);
sum_x2 = sum(x.^2);
x_m = sum_x / n;
y_m = sum_y / n;
st = 0;
sr = 0;

a1 = (n * sum_xy - sum_x * sum_y) / (n * sum_x2 - sum_x^2);
a0 = y_m - a1 * x_m;

for i = 1 : n
    st = st + (y(1, i) - y_m)^2;
    sr = sr + (y(1, i) - a1 * x(1, i) - a0)^2;
end

r2 = (st - sr) / st;

end