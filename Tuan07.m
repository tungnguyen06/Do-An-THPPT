%[text] Tên: Nguyễn Quang Tùng
%[text] MSSV: 24207047
%[text] # Báo cáo Lab 7
%[text] ## Bài 1:
%[text] Cho hàm số y = arcsin(x) với các giá trị tại: x = \[0.1 0.3 0.5 0.7 0.9\] và y = \[0.1002 0.3047 0.5236 0.7754 1.1198\]. Tính gần đúng đạo hàm của y tại x = 0.5 và so sánh với đạo hàm chính xác ($\\frac{1}{\\sqrt{1-x^2}}$)
%[text] a. Áp dụng công thức Taylor xấp xỉ trung tâm với sai số cắt cụt 𝑂(ℎ2)
%[text] b. Đa thức nội suy (sử dụng phương pháp nội suy Lagrange)
xi = [0.1 0.3 0.5 0.7 0.9];
yi = [0.1002 0.3047 0.5236 0.7754 1.1198];

% Cau a:
idx = 3;
h = xi(idx + 1) - xi(idx);

syms x;
y = 1/((1 - x^2)^(1/2));

df_exact = (subs(y, 0.5 + h) - subs(y, 0.5 - h)) / (2 * h);

df_taylor = (yi(idx + 1) - yi(idx - 1)) / (2 * h);

err_taylor = abs(df_taylor - df_exact);

fprintf('Đạo hàm chính xác: %f\n', df_exact); %[output:77d53f20]
fprintf('Đạo hàm gần đúng:  %f\n', df_taylor); %[output:7218effb]
fprintf('Sai số tuyệt đối:  %f\n', err_taylor); %[output:12771173]

% Cau b:
syms xl;
P_poly = Lagrange(xi, yi, xl);
dP_poly = diff(P_poly, xl);
df_lagrange = double(subs(dP_poly, xl, 0.5));
err_lagrange = abs(df_lagrange - double(df_exact));

fprintf('Đạo hàm chính xác:             %f\n', df_exact); %[output:14eb5a8a]
fprintf('Đạo hàm bằng nội suy Lagrange: %f\n', df_lagrange); %[output:610043ad]
fprintf('Sai số tuyệt đối:              %f\n', err_lagrange); %[output:4c1d08bc]
%[text] ## Bài 2:
%[text] a. Viết function tính gần đúng tích phân của một hàm số f(x) bất kỳ trong đoạn \[a, b\] sử dụng công thức hình thang với N đoạn con bằng nhau.
%[text] Function y = TichPhanHinhThang(fx, a, b, N)
%[text] b. Áp dụng hàm trên để tính gần đúng tích phân của hàm số $f(x)=x^3sin(x)$ trong đoạn \[0, 1\] với N = 10. So sánh với kết quả sử dụng hàm quad của Matlab.
fx = @(x) (x.^3) .* sin(x);
a = 0;
b = 1;
N = 10;

y_ht = TichPhanHinhThang(fx, a, b, N);
y_quad = quad(fx, a, b);
sai_so_ht = abs(y_ht - y_quad);

fprintf('Hình thang (N = %d): %.8f\n', N, y_ht); %[output:7cb9de10]
fprintf('Hàm quad:            %.8f\n', y_quad); %[output:4adcbe99]
fprintf('Sai số tuyệt đối:    %.8f\n', sai_so_ht); %[output:2f65eeb8]
%[text] ## Bài 3:
%[text] a. Viết function tính gần đúng tích phân của một hàm số f(x) bất kỳ trong đoạn \[a, b\] sử  dụng công thức Simpson với N đoạn con bằng nhau.
%[text] Function y = TichPhanSimpson(fx, a, b, N)
%[text] b. Áp dụng hàm trên tính gần đúng tích phân của hàm số 𝑓(𝑥) = 𝑥3sin(𝑥)  trong đoạn \[0,1\]  với N = 10. So sánh với kết quả sử dụng hàm quad của Matlab.
fx = @(x) (x.^3) .* sin(x);
a = 0;
b = 1;
N = 10;

y_simp = TichPhanSimpson(fx, a, b, N);
y_quad = quad(fx, a, b);
sai_so_simp = abs(y_simp - y_quad);

fprintf('Simpson (N = %d):    %.8f\n', N, y_simp); %[output:986c7bd8]
fprintf('Hàm quad:            %.8f\n', y_quad); %[output:06d3a1f4]
fprintf('Sai số tuyệt đối:    %.8f\n', sai_so_simp); %[output:235659b9]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:77d53f20]
%   data: {"dataType":"text","outputData":{"text":"Đạo hàm chính xác: 0.879988\n","truncated":false}}
%---
%[output:7218effb]
%   data: {"dataType":"text","outputData":{"text":"Đạo hàm gần đúng:  1.176750\n","truncated":false}}
%---
%[output:12771173]
%   data: {"dataType":"text","outputData":{"text":"Sai số tuyệt đối:  0.296762\n","truncated":false}}
%---
%[output:14eb5a8a]
%   data: {"dataType":"text","outputData":{"text":"Đạo hàm chính xác:             0.879988\n","truncated":false}}
%---
%[output:610043ad]
%   data: {"dataType":"text","outputData":{"text":"Đạo hàm bằng nội suy Lagrange: 1.144167\n","truncated":false}}
%---
%[output:4c1d08bc]
%   data: {"dataType":"text","outputData":{"text":"Sai số tuyệt đối:              0.264179\n","truncated":false}}
%---
%[output:7cb9de10]
%   data: {"dataType":"text","outputData":{"text":"Hình thang (N = 10): 0.17965158\n","truncated":false}}
%---
%[output:4adcbe99]
%   data: {"dataType":"text","outputData":{"text":"Hàm quad:            0.17709857\n","truncated":false}}
%---
%[output:2f65eeb8]
%   data: {"dataType":"text","outputData":{"text":"Sai số tuyệt đối:    0.00255301\n","truncated":false}}
%---
%[output:986c7bd8]
%   data: {"dataType":"text","outputData":{"text":"Simpson (N = 10):    0.17710232\n","truncated":false}}
%---
%[output:06d3a1f4]
%   data: {"dataType":"text","outputData":{"text":"Hàm quad:            0.17709857\n","truncated":false}}
%---
%[output:235659b9]
%   data: {"dataType":"text","outputData":{"text":"Sai số tuyệt đối:    0.00000376\n","truncated":false}}
%---
