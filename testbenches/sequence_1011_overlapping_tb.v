// testbench with overlapping

`timescale 1ns/1ps
module fsm_1011_tb;

  reg clk;
  reg rst;
  reg in;
  wire out;

  fsm_1011 dut (
    .clk(clk),
    .rst(rst),
    .in(in),
    .out(out)
  );

  // Clock generation
  always #5 clk = ~clk;

  initial begin
    $dumpfile("fsm_1011.vcd");
    $dumpvars(0, fsm_1011_tb);

    clk = 0;
    rst = 0;
    in  = 0;

    // Reset
    #5  rst = 1;
    #10 rst = 0;

    // Input stream: 1 0 1 1 0 1 1 (overlapping)
    #10 in = 1;
    #10 in = 0;
    #10 in = 1;
    #10 in = 1;  // detect here

    #10 in = 0;
    #10 in = 1;
    #10 in = 1;  // detect again

    #100 $finish;
  end

endmodule
