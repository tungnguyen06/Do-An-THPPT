function [x, y] = HienAnHinhThang(fxy, xdau, xcuoi, y0, N, e)
%   HienAnHinhThang giải gần đúng PTVP y' = f(x,y) bằng phương pháp hiện ẩn
%   hình thang
%   Cú pháp: [x, y] = HienAnHinhThang(fxy, xdau, xcuoi, y0, N, e)
arguments (Input)
    fxy
    xdau
    xcuoi
    y0
    N
    e
end

arguments (Output)
    x
    y
end

    h = (xcuoi - xdau) / N;
    x = xdau : h : xcuoi;
    y = x;
    y(1) = y0;
    for i = 1:N
        y(i+1) = y(i) + h * fxy(x(i), y(i));
        for j = 1:2000
            c = y(i+1);
            y(i+1) = y(i) + (h / 2) * (fxy(x(i), y(i)) + fxy(x(i+1), y(i+1)));
            if abs(y(i+1) - c) < e
                break;
            end
        end
    end
end