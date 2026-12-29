// -----------------------------------------------------------------------------
// A5 regfile_props: assertions for the B5 register file. YOU write the properties.
// Every port of regfile comes IN here, outputs included: this module only watches, it drives nothing.
// The checker replays a clean trace (no assertion may fire) and four mutant traces (each must make at
// least one fire). Write these three properties; README.md, A5, explains each one.
//   RP1  x0 always reads 0, on both ports                      (an immediate assertion)
//   RP2  a value written in one cycle reads back in the next   (a concurrent assertion with $past)
//   RP3  every read is 0 in the cycle after a reset            (a concurrent assertion)
// Give every assertion a label and an else $error("...") message.
// -----------------------------------------------------------------------------
module regfile_props (
  input logic        clk,
  input logic        rst_n,
  input logic [4:0]  rs1_i,
  input logic [4:0]  rs2_i,
  input logic [31:0] rs1_data_o,
  input logic [31:0] rs2_data_o,
  input logic        we_i,
  input logic [4:0]  rd_i,
  input logic [31:0] rd_data_i
);
  // TODO: RP1, RP2 (both ports), RP3.

endmodule
