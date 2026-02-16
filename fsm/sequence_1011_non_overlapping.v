
// FSM 1011 NON OVERLAPPING

module fsm_1011_NO (
  input  wire clk,
  input  wire rst,
  input  wire in,
  output reg  out
);

  // State encoding
  parameter s0 = 2'b00,  // no match
            s1 = 2'b01,  // seen 1
            s2 = 2'b10,  // seen 10
            s3 = 2'b11;  // seen 101

  reg [1:0] c_state, n_state;

  // State register
  always @(posedge clk or posedge rst) begin
    if (rst)
      c_state <= s0;
    else
      c_state <= n_state;
  end

  // Next-state & output logic (Mealy)
  always @(*) begin
    n_state = c_state;   // default
    out     = 1'b0;      // default

    case (c_state)

      s0: begin
        if (in) n_state = s1;
        else    n_state = s0;
      end

      s1: begin
        if (in) n_state = s1;
        else    n_state = s2;
      end

      s2: begin
        if (in) n_state = s3;
        else    n_state = s0;
      end

      s3: begin
        if (in) begin
          out     = 1'b1; // 1011 detected
          n_state = s0;   //non-overlapping
        end else
          n_state = s0;
      end

      default: n_state = s0;
    endcase
  end

endmodule
