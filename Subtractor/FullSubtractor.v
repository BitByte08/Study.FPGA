module FullSubtractor(
    x, y, bin,
    d, bout
);

input x, y, bin;
output d, bout;
wire w1, w2, w3;

HalfSubtractor u1(.x(x), .y(y), .d(w1), .b(w2));
HalfSubtractor u2(.x(w1), .y(bin), .d(d), .b(w3));

assign bout = w2 | w3;

endmodule