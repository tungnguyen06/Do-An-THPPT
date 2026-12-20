function y = TichPhanSimpson(fx, a, b, N)
%TICHPHANSIMPSON Tính gần đúng tích phân bằng công thức Simpson
%   Chia đoạn [a, b] thành N đoạn con bằng nhau (N nên là số chẵn).

arguments (Input)
    fx
    a
    b
    N
end

arguments (Output)
    y
end

if mod(N, 2) ~= 0
    warning('Công thức Simpson chuẩn yêu cầu số đoạn N chẵn. Tự động tăng N lên %d.', N + 1);
    N = N + 1;
end

h = (b - a) / N;
tong_le = 0;
tong_chan = 0;

for i = 1:(N - 1)
    xi = a + i * h;
    if mod(i, 2) == 1
        tong_le = tong_le + fx(xi);
    else
        tong_chan = tong_chan + fx(xi);
    end
end

y = (h / 3) * ((fx(a) + fx(b)) + 4 * tong_le + 2 * tong_chan);
end