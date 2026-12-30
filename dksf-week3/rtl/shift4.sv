// with lint, log it in DEBUG.md, then fix it.
// -----------------------------------------------------------------------------

module shift4 (
  input  logic       clk,
  input  logic       rst_n,
  input  logic       en_i,
  input  logic       d_i,
  output logic [3:0] q_o
);

  always_ff @(posedge clk) begin
    if (!rst_n) begin
      q_o <= 4'b0000;
    end else if (en_i) begin
      q_o[0] <= d_i;
      q_o[1] <= q_o[0];
      q_o[2] <= q_o[1];
      q_o[3] <= q_o[2];
    end
  end

endmodule
