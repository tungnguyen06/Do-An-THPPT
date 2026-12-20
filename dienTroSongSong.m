function R_td = dienTroSongSong(danhSachR)
% Khai báo và kiểm tra đầu vào
% Hàm tính điện trở tương đương cho N điện trở mắc song song
% Cách dùng: R_td = dienTroSongSong(danhSachR)
arguments (Input)
    danhSachR (1,:) double {mustBeNumeric, mustBePositive} 
    % (1,:) nghĩa là đầu vào là một mảng hàng chứa các số dương (giá trị điện trở không thể âm)
end

% Khai báo đầu ra
arguments (Output)
    R_td double
end

% Tính điện trở tương đương
R_temp = 1./danhSachR;
R_td = 1./sum(R_temp);
end