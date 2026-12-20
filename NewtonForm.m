function result = NewtonForm(xa, da, x)
%NEWTONFORM Tính giá trị đa thức nội suy Newton từ bảng tỷ hiệu
%   Cách dùng: result = NewtonForm(xa, da, x)
arguments (Input)
    xa 
    da 
    x
end
arguments (Output)
    result 
end
n = length(da);
result = da(n);
for i = n-1:-1:1
    result = result * (x - xa(i)) + da(i);
end
end