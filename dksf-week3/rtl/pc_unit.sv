// -----------------------------------------------------------------------------
// A3 pc_unit: B1 program counter and next-PC logic of Kalam-SoC. Same module name and ports as the
// chip: do not rename. It uses ctrl_t from the chip's own package, lib/kalam/rv32i_pkg.sv.
// Spec: pc_o is a flop. At each rising edge it takes the next PC:
//         JALR                      -> alu_res_i with bit 0 cleared (the ALU computed rs1 + imm)
//         JAL, or a taken branch    -> pc + imm_i
//         anything else             -> pc + 4
//       pc4_o = pc + 4 (for the link register of JAL and JALR).
//       misaligned_o = 1 when a jump or a taken branch has a target that is not a multiple of 4.
//       halt_i = 1 at an edge: the PC stays where it is and halted_o becomes 1, and stays 1.
//       rst_n = 0 or core_hold_i = 1 at a rising edge: pc = 0 and halted = 0.
// STARTER CODE: two TODOs, and one hidden bug. Find the bug, log it in DEBUG.md, then fix it.
// -----------------------------------------------------------------------------
module pc_unit
  import rv32i_pkg::ctrl_t;
(
  input  logic        clk,
  input  logic        rst_n,
  input  logic        core_hold_i,
  input  logic        halt_i,
  input  ctrl_t       ctrl_i,
  input  logic        br_taken_i,
  input  logic [31:0] imm_i,
  input  logic [31:0] alu_res_i,
  output logic [31:0] pc_o,
  output logic [31:0] pc4_o,
  output logic        halted_o,
  output logic        misaligned_o
);
  logic [31:0] pc_q, next_pc;
  logic        halted_q;

  assign pc4_o = pc_q + 32'd4;

  always_comb begin
    // TODO: JALR goes to alu_res_i with bit 0 cleared. Add it, and think about which case wins.
    if (ctrl_i.jal || (ctrl_i.branch && br_taken_i)) next_pc = pc_q + imm_i;
    else                                             next_pc = pc4_o;
  end

  // TODO: misaligned_o, from the spec above.
  assign misaligned_o = 1'b0;

  always_ff @(posedge clk) begin
    if (!rst_n || core_hold_i) pc_q <= 32'd0;
    else if (!halted_q && !halt_i) pc_q <= next_pc;
  end

  always_ff @(posedge clk) begin
    if (halt_i) halted_q <= 1'b1;
  end

  assign pc_o     = pc_q;
  assign halted_o = halted_q;

  logic _unused;
  assign _unused = &{1'b0, ctrl_i, alu_res_i};     // B1 reads only a few fields of ctrl_i
endmodule
