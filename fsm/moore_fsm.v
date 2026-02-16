
//FSM MOORE PROGRAM

module fsm_moore(
  input clk,
  input rst,
  input in,
  output reg out
);
  
  parameter s0=1'b0,
            s1=1'b1;
  
  reg c_state,n_state;
  
  always @(posedge clk or posedge rst) begin
    if(rst)
      c_state<=s0;
    else 
      c_state<=n_state;
  end
  
  always @(*) begin    // next_state logic
    n_state=c_state;
    case(c_state)
      s0:
        if(in)
          n_state=s1;
      s1:
        if(!in)
          n_state=s0;
      
      default: n_state=s0;
      endcase
  end
  
  always @(*) begin       // current state
    case(c_state)
      s0:
        out=1'b0;
      s1:
        out=1'b1;
      
      default: out=1'b0;
    endcase
  end
endmodule
        
    