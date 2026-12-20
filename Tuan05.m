%[text] Tên: Nguyễn Quang Tùng
%[text] MSSV: 24207047
%[text] # Báo cáo Lab 5
%[text] ## Bài 1:
%[text] a. Viết hàm (function) trong Matlab để tìm giá trị nội suy sử dụng đa thức nội suy Lagrange
%[text] b. Áp dụng để tìm giá trị nội suy tại x = 0.14 và x = 0.46. Cho biết 2 các giá trị đầu vào cho  nội suy:  $x = \[0.1, 0.2, 0.3, 0.4\], y = \[0.09983, 0.19867, 0.29552, 0.38942\].$
%[text] c. So sánh sai số giữa kết quả của b với sin(0.14) và sin(0.46).
%[text] d. Viết chương trình tìm đa thức nội suy Lagrange sử dụng kiểu dữ liệu syms trong Matlab 
% Cau b:
xa = [0.1, 0.2, 0.3, 0.4];
ya = [0.09983, 0.19867, 0.29552, 0.38942];

% Tính giá trị nội suy tại x = 0.14 và x = 0.46
y_014 = Lagrange(xa, ya, 0.14);
y_046 = Lagrange(xa, ya, 0.46);

disp(['Gia tri noi suy tai x = 0.14 la: ', num2str(y_014)]); %[output:9498d247]
disp(['Gia tri noi suy tai x = 0.46 la: ', num2str(y_046)]); %[output:7fabec5f]

% Cau c:
exact_014 = sin(0.14);
exact_046 = sin(0.46);

saiso_014 = abs(y_014 - exact_014);
saiso_046 = abs(y_046 - exact_046);

disp(['Sai so tai x = 0.14 la: ', num2str(saiso_014)]); %[output:0ca1ca71]
disp(['Sai so tai x = 0.46 la: ', num2str(saiso_046)]); %[output:61ce7ad4]

% Cau d:
xa = [0.1, 0.2, 0.3, 0.4];
ya = [0.09983, 0.19867, 0.29552, 0.38942];
syms x;
P_poly = Lagrange(xa, ya, x);
P_poly = expand(P_poly);
disp(P_poly); %[output:5bb12e73]
%[text] ## Bài 2:
%[text] a. Viết hàm Matlab để thực hiện chức năng tính tỷ hiệu các cấp theo thuật toán ở phần lý thuyết  
%[text] function d = DividedDifference(xa, ya)
%[text] b. Viết hàm Matlab để tìm giá trị nội suy bằng đa thức nội suy Newton  
%[text] function result = NewtonForm(xa, da, x)
%[text] c. Kết hợp 2 hàm để được 1 hàm tìm giá trị nội suy Newton  
%[text] function result = NewtonInterpolation(xa, ya, x)
%[text] d. Áp dụng tìm giá trị nội suy tại x = 0.14 và x = 0.46. Cho biết 2 các giá trị đầu vào cho nội  suy: $x = \[0.1, 0.2, 0.3, 0.4\], y = \[0.09983, 0.19867, 0.29552, 0.38942\]$.So sánh kết quả  nội suy với phương pháp nội suy Lagrange
%[text] e. Tìm biểu thức nội suy Newton sử dụng kiểu dữ liệu syms trong Matlab
% Câu d:
xa = [0.1, 0.2, 0.3, 0.4];
ya = [0.09983, 0.19867, 0.29552, 0.38942];

% Tính bằng phương pháp Newton
y_newton_014 = NewtonInterpolation(xa, ya, 0.14);
y_newton_046 = NewtonInterpolation(xa, ya, 0.46);

% Tính bằng phương pháp Lagrange (từ Bài 1)
y_lagrange_014 = Lagrange(xa, ya, 0.14);
y_lagrange_046 = Lagrange(xa, ya, 0.46);

disp(['Newton tại x = 0.14: ', num2str(y_newton_014)]); %[output:9edd3460]
disp(['Lagrange tại x = 0.14: ', num2str(y_lagrange_014)]); %[output:5806f344]
disp(['Newton tại x = 0.46: ', num2str(y_newton_046)]); %[output:2255fe3e]
disp(['Lagrange tại x = 0.46: ', num2str(y_lagrange_046)]); %[output:62a9bb00]

% Câu e:
xa = [0.1, 0.2, 0.3, 0.4];
ya = [0.09983, 0.19867, 0.29552, 0.38942];
syms x;
P_newton_sym = NewtonInterpolation(xa, ya, x);
P_newton_sym = expand(P_newton_sym);
disp(P_newton_sym); %[output:240a0f50]
%[text] 

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:9498d247]
%   data: {"dataType":"text","outputData":{"text":"Gia tri noi suy tai x = 0.14 la: 0.13954\n","truncated":false}}
%---
%[output:7fabec5f]
%   data: {"dataType":"text","outputData":{"text":"Gia tri noi suy tai x = 0.46 la: 0.44394\n","truncated":false}}
%---
%[output:0ca1ca71]
%   data: {"dataType":"text","outputData":{"text":"Sai so tai x = 0.14 la: 2.4536e-07\n","truncated":false}}
%---
%[output:61ce7ad4]
%   data: {"dataType":"text","outputData":{"text":"Sai so tai x = 0.46 la: 3.467e-06\n","truncated":false}}
%---
%[output:5bb12e73]
%   data: {"dataType":"symbolic","outputData":{"name":"","value":"$$ -\\frac{4\\,x^3 }{25}-\\frac{7\\,x^2 }{2000}+\\frac{20013\\,x}{20000}-\\frac{1}{25000} $$"}}
%---
%[output:9edd3460]
%   data: {"dataType":"text","outputData":{"text":"Newton tại x = 0.14: 0.13954\n","truncated":false}}
%---
%[output:5806f344]
%   data: {"dataType":"text","outputData":{"text":"Lagrange tại x = 0.14: 0.13954\n","truncated":false}}
%---
%[output:2255fe3e]
%   data: {"dataType":"text","outputData":{"text":"Newton tại x = 0.46: 0.44394\n","truncated":false}}
%---
%[output:62a9bb00]
%   data: {"dataType":"text","outputData":{"text":"Lagrange tại x = 0.46: 0.44394\n","truncated":false}}
%---
%[output:240a0f50]
%   data: {"dataType":"symbolic","outputData":{"name":"","value":"$$ -\\frac{1441151880758597\\,x^3 }{9007199254740992}-\\frac{3940649673946313\\,x^2 }{1125899906842624000}+\\frac{4506526967128284717\\,x}{4503599627370496000}-\\frac{36028797018941}{900719925474099200} $$"}}
%---
