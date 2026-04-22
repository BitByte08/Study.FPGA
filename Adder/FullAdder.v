module FullAdder(
    x, y, cin, 
    s, cout
);

input x, y, cin;
output s, cout;
wire w1, w2, w3;

HalfAdder u1(.x(x), .y(y), .s(w1), .c(w2));
HalfAdder u2(.x(w1), .y(cin), .s(s), .c(w3));

assign cout = w2 | w3;

endmodule
