
// testbench for moore fsm

module fsm_moore_tb;
  reg clk;
  reg rst;
  reg in;
  wire out;
  
  fsm_moore dut(
    .clk(clk),.rst(rst),
    .in(in),.out(out)
  );
  
  always #5 clk=~clk;
  
  initial begin
    $dumpfile("fsm_moore.vcd");
    $dumpvars(0,fsm_moore_tb);
    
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