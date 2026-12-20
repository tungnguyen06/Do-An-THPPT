function [x,y] = Ole(fxy, xdau, xcuoi, y0, N)
%   Ole giải gần đúng PTVP y' = f(x,y) bằng phương pháp euler
%   Cú pháp: [x,y] = Ole(fxy, xdau, xcuoi, y0, N)
arguments (Input)
    fxy   
    xdau double 
    xcuoi double
    y0 double   
    N double    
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
        y(i + 1) = y(i) + h * fxy(x(i), y(i));
    end
end