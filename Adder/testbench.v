`timescale 10ns/100ps;

module testbench();

reg x, y, cin;
wire s, cout;

FullAdder u1(.x(x), .y(y), .cin(cin), .s(s), .cout(cout));

initial begin
    x=0;y=0;cin=0;
    #10 x=0;y=0;cin=1;
    #10 x=0;y=1;cin=0;
    #10 x=0;y=1;cin=1;
    #10 x=1;y=0;cin=0;
    #10 x=1;y=0;cin=1;
    #10 x=1;y=1;cin=0;
    #10 x=1;y=1;cin=1;
end

endmodule