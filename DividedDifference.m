function d = DividedDifference(xa, ya)
%DIVIDEDDIFFERENCE Tính tỷ hiệu các cấp theo thuật toán nội suy Newton
%   Cách dùng: d = DividedDifference(xa, ya)
arguments (Input)
    xa 
    ya 
end
arguments (Output)
    d 
end
n = length(xa);
d = ya;
for i = 1:n
    for j = 1:i-1
        d(i) = (d(j) - d(i)) / (xa(j) - xa(i));
    end
end
end