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

  // RP1: x0 always reads zero on both read ports
  always_comb begin
    if (rs1_i == 5'd0)
      rp1_rs1: assert (rs1_data_o == 32'd0)
        else $error("RP1: rs1 x0 read is not zero");

    if (rs2_i == 5'd0)
      rp1_rs2: assert (rs2_data_o == 32'd0)
        else $error("RP1: rs2 x0 read is not zero");
  end

  // RP2: A valid write must be visible on both read ports next cycle
  rp2_rs1: assert property (
    @(posedge clk)
    disable iff (!rst_n)
    ($past(rst_n) && $past(we_i) && ($past(rd_i) != 5'd0) &&
     (rs1_i == $past(rd_i)))
    |-> (rs1_data_o == $past(rd_data_i))
  ) else $error("RP2: rs1 did not read back previous write");

  rp2_rs2: assert property (
    @(posedge clk)
    disable iff (!rst_n)
    ($past(rst_n) && $past(we_i) && ($past(rd_i) != 5'd0) &&
     (rs2_i == $past(rd_i)))
    |-> (rs2_data_o == $past(rd_data_i))
  ) else $error("RP2: rs2 did not read back previous write");

  // RP3: Both read ports must return zero after a reset
  rp3_reset: assert property (
    @(posedge clk)
    $past(!rst_n)
    |-> (rs1_data_o == 32'd0 && rs2_data_o == 32'd0)
  ) else $error("RP3: read data is not zero after reset");
endmodule
