function [omega, Z_bien_do] = bienDoRLC(R, L, C)
% Hàm dùng để tính biên độ của mạch RLC và vẽ biên độ theo w
% Cách dùng: [omega, Z_bien_do] = bienDoRLC(R, L, C)
arguments (Input)
    R double
    L double
    C double
end

arguments (Output)
    omega double
    Z_bien_do double
end

omega = linspace(0.001, pi, 1000);
Z_eq = R+1i*omega*L+1./(1i*omega*C);
Z_bien_do = abs(Z_eq);

figure;
plot(omega, Z_bien_do, 'LineWidth', 2);
grid on;
xlabel('Tần số góc \omega (rad/s)');
ylabel('Biên độ tổng trở |Z_{eq}| (\Omega)');
title('Biểu đồ biên độ tổng trở mạch RLC nối tiếp');
end