// FSM WITH OVERLAPPING

module fsm_1011 (
  input  wire clk,
  input  wire rst,
  input  wire in,
  output reg  out
);

  parameter s0 = 2'b00,  // no match
            s1 = 2'b01,  // seen 1
            s2 = 2'b10,  // seen 10
            s3 = 2'b11;  // seen 101

  reg [1:0] c_state, n_state;

  always @(posedge clk or posedge rst) begin
    if (rst)
      c_state <= s0;
    else
      c_state <= n_state;
  end
  
  // Next-state & output logic (Mealy)
  always @(*) begin
    n_state = c_state;   // so like we are in s0=0 if in=1 go to s1 if in=0 go to s0 or stay in s0 and and if time changes to some value ns the in goes to 0 to 1 then the s0 condition states that if in=1 go to s1 this clarifies that if it is same position the c_state value should go the n_state and here example s0=0 and in=0 and here c_state=0 and it goes into n_state which is 0??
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
          n_state = s1;   // overlapping
        end else
          n_state = s2;
      end

      default: n_state = s0;
    endcase
  end

endmodule
