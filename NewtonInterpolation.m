function result = NewtonInterpolation(xa, ya, x)
%NEWTONINTERPOLATION Kết hợp tỷ hiệu và dạng Newton để tính giá trị nội suy
%   Cách dùng: result = NewtonInterpolation(xa, ya, x)
arguments (Input)
    xa 
    ya 
    x 
end
arguments (Output)
    result 
end
da = DividedDifference(xa, ya);
result = NewtonForm(xa, da, x);
end