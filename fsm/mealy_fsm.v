// FSM MEALY PROGRAM

module fsm_mealy(
  input clk,
  input rst,
  input in,
  output reg out
);
  
  parameter s0=1'b0,
            s1=1'b1;
  
  reg c_state, n_state;
  
  always @(posedge clk or posedge rst) begin
    if(rst)
      c_state <= s0;
    else 
      c_state <= n_state;
  end
  
  always @(*) begin    // next_state logic
    n_state = c_state;
    case(c_state)
      s0:
        if(in)
          n_state = s1;
      s1:
        if(!in)
          n_state = s0;
      
      default: n_state = s0;
    endcase
  end
  
  always @(*) begin       // output logic (depends on state AND input) - MEALY
    case(c_state)
      s0:
        out = in ? 1'b1 : 1'b0;    // Output changes based on input immediately
      s1:
        out = in ? 1'b0 : 1'b1;    // Different output for same state based on input
      
      default: out = 1'b0;
    endcase
  end
  
endmodule