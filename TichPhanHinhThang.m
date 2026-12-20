function y = TichPhanHinhThang(fx, a, b, N)
%TICHPHANHINHTHANG Tính gần đúng tích phân bằng công thức hình thang
%   Chia đoạn [a, b] thành N đoạn con bằng nhau.

arguments (Input)
    fx
    a
    b
    N
end

arguments (Output)
    y
end

h = (b - a) / N;
tong_giua = 0;
for i = 1:(N - 1)
    xi = a + i * h;
    tong_giua = tong_giua + fx(xi);
end
y = (h / 2) * ((fx(a) + fx(b)) + 2 * tong_giua);
end