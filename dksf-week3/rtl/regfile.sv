// -----------------------------------------------------------------------------
// A2 regfile: B5 register file of Kalam-SoC. Same module name and ports as the chip: do not rename.
// Spec: 32 registers x0..x31 of 32 bits. x0 ALWAYS reads 0, and a write to x0 changes nothing.
//       Two read ports, combinational: rs1_data_o = x[rs1_i], rs2_data_o = x[rs2_i], at once.
//       One write port: at the rising clk edge, if we_i = 1, x[rd_i] takes rd_data_i.
//       rst_n = 0 at a rising edge clears every register (synchronous reset).
// STARTER CODE: this compiles, but it hides a bug. Find it, log it in DEBUG.md, then fix it.
// -----------------------------------------------------------------------------
module regfile (
  input  logic        clk,
  input  logic        rst_n,
  input  logic [4:0]  rs1_i,
  input  logic [4:0]  rs2_i,
  output logic [31:0] rs1_data_o,
  output logic [31:0] rs2_data_o,
  input  logic        we_i,
  input  logic [4:0]  rd_i,
  input  logic [31:0] rd_data_i
);

  logic [31:0] x_q [0:31];

  always_ff @(posedge clk) begin
    if (!rst_n) begin
      for (int i = 0; i < 32; i++)
        x_q[i] <= 32'd0;
    end
    else if (we_i && rd_i != 5'd0) begin
      x_q[rd_i] <= rd_data_i;
    end
  end

  assign rs1_data_o = (rs1_i == 5'd0) ? 32'd0 : x_q[rs1_i];
  assign rs2_data_o = (rs2_i == 5'd0) ? 32'd0 : x_q[rs2_i];

endmodule
