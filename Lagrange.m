function result = Lagrange(xa, ya, x)
%LAGRANGE Tính giá trị nội suy sử dụng đa thức nội suy Lagrange
%   Cách dùng: result = Lagrange(xa, ya, x)
arguments (Input)
    xa    
    ya 
    x 
end
arguments (Output)
    result 
end
n = length(xa);
result = 0;
for i = 1:n
    product = ya(i);
    for j = 1:n
        if i ~= j
            product = product * (x - xa(j)) / (xa(i) - xa(j));
        end
    end
    result = result + product;
end
end