%[text] Tên: Nguyễn Quang Tùng
%[text] MSSV: 24207047
%[text] # Báo cáo Lab 4
%[text] ## Bài 1:
%[text] c. Dựa vào thuật toán ở phần lý thuyết, hoàn thành hàm giải hệ phương trình bằng phương  pháp Gauss  
%[text] function x = Gauss(A,b)  
%[text] d. Áp dụng hàm Gauss để tìm đáp án cho bài 4 của bài Lab 1
A = [1/10+1/20 -1/10 -1/20; 
    -1/10 1/10+1/50+1/40 -1/40;
    -1/20 -1/40 1/20+1/40];
b = [5; 0; 2];
x = Gauss(A, b);

disp('Nghiệm x:'); disp(x); %[output:78e6385e]
%[text] ## Bài 2:
%[text] a. Dựa vào code Matlab ở phần lý thuyết giải nghiệm hệ phương trình bằng phương  pháp phân tích LU. Hãy viết 1 thuật toán khác để thực hiện tách thành ma trận LU và giải nghiệm  
%[text] b. Áp dụng để tìm án cho bài 5 của bài Lab 1.
A = [40 -10 -30;
    -10 30 -5;
    -30 -5 65];
b = [10; 0; 0];

[L, U] = LUdec_Crout(A);
x = LUsol_Crout(L, U, b);

disp('Ma trận L:'); disp(L); %[output:3df6132e]
disp('Ma trận U:'); disp(U); %[output:68494a1b]
disp('Nghiệm x:'); disp(x); %[output:90787ec3]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:78e6385e]
%   data: {"dataType":"text","outputData":{"text":"Nghiệm x:\n  404.2857\n  350.0000\n  412.8571\n\n","truncated":false}}
%---
%[output:3df6132e]
%   data: {"dataType":"text","outputData":{"text":"Ma trận L:\n   40.0000         0         0\n  -10.0000   27.5000         0\n  -30.0000  -12.5000   36.8182\n\n","truncated":false}}
%---
%[output:68494a1b]
%   data: {"dataType":"text","outputData":{"text":"Ma trận U:\n    1.0000   -0.2500   -0.7500\n         0    1.0000   -0.4545\n         0         0    1.0000\n\n","truncated":false}}
%---
%[output:90787ec3]
%   data: {"dataType":"text","outputData":{"text":"Nghiệm x:\n    0.4753\n    0.1975\n    0.2346\n\n","truncated":false}}
%---
