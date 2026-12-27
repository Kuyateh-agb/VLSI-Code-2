`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Alfred Kuyateh
module traffic_light_tb;
reg clk, rst;
wire [2:0] MainHwy, SideRd;

always #5 clk = ~clk;
traffic_light myDUT(.clk(clk),.rst(rst),
            .MainHwy(MainHwy), .SideRd(SideRd));

// Clock genegration
initial clk = 0;
always #5 clk = ~clk;

// Reset
initial begin
    rst =1; #10;
    rst = 0; #1300;
    $finish;
end

endmodule
