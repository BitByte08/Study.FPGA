module FullAdder(
    x, y, cin, 
    s, cout
);

input x, y, cin;
output s, cout;
wire w1, r1, r2;

HalfAdder u1(.x(x), .y(y), .s(w1), .c(r1));
HalfAdder u2(.x(w1), .y(cin), .s(s), .c(r2));

assign cout = r1 | r2;

endmodule
