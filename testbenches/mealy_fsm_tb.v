// testbench for mealy fsm


`timescale 1ns/1ps

module fsm_mealy_tb;
  reg clk;
  reg rst;
  reg in;
  wire out;
  
  fsm_mealy dut(
    .clk(clk),.rst(rst),
    .in(in),.out(out)
  );
  
  always #5 clk=~clk;
  
  initial begin
    $dumpfile("fsm_mealy.vcd");
    $dumpvars(0,fsm_mealy_tb);
    
    clk=0;
    rst=0;
    in=0;
    
    #5 rst=1;
    
    #10 rst=0;
    
    #10 in=0;
    #10 in=1;
    #10 in=0;
    #10 in=0;
    #10 in=1;
    #10 in=1;
    #10 in=0;
    
    #100 $finish;
  end
endmodule