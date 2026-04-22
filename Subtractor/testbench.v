`timescale 10ns/100ps

module testbench();

reg x, y, bin;
wire d, bout;

FullSubtractor u1(.x(x), .y(y), .bin(bin), .d(d), .bout(bout));

initial begin
    x=0;y=0;bin=0;
    #10 x=0;y=0;bin=1;
    #10 x=0;y=1;bin=0;
    #10 x=0;y=1;bin=1;
    #10 x=1;y=0;bin=0;
    #10 x=1;y=0;bin=1;
    #10 x=1;y=1;bin=0;
    #10 x=1;y=1;bin=1;
end

endmodule