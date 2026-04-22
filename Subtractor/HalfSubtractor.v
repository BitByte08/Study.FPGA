module HalfSubtractor(
    x, y, 
    d, b
);

input x, y;
output d, b;
reg d,b;

always @ (x, y)
begin
    d=1;b=0;
    if(x==y) d=0;
    if(x!=y && y==1) b=1;
end

endmodule