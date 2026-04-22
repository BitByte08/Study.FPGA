module HalfAdder(
    x, y, 
    s, c
);

input x, y;
output s, c;

reg s, c;

always @ (x or y)
begin
    s = 1; c = 0;
    if(x==y) s = 0;
    if(x==y && x == 1) c = 1;
end

endmodule