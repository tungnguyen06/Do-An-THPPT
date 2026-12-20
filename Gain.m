function gain = Gain(R,C)
% Hàm dùng để tính độ lợi và vẽ độ lợi theo w
% Cách dùng: gain = Gain(R,C)
arguments (Input)
    R double
    C double
end

arguments (Output)
    gain double
end

omega = 0 : 0.01 : pi;
H = 1 ./ (1j .* omega .* R .* C + 1);
gain = abs(H);

figure;
plot(omega, gain, 'LineWidth', 2);
grid on;
xlabel('Tần số góc \omega (rad/s)');
ylabel('|V_{out} / V_{in}|');
title('Đặc tuyến biên độ mạch lọc thông thấp');
end