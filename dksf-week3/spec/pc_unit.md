# Block: B1 Program Counter Unit
Purpose: Maintains the current program counter and calculates the next instruction address.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| clk | in | 1 | Rising-edge clock |
| rst_n | in | 1 | Active-low synchronous reset |
| core_hold_i | in | 1 | Holds the core in reset state |
| halt_i | in | 1 | Requests the processor to halt |
| ctrl_i | in | ctrl_t | Control signals from decoder |
| br_taken_i | in | 1 | Indicates a taken conditional branch |
| imm_i | in | 32 | Sign-extended instruction immediate |
| alu_res_i | in | 32 | ALU result used for JALR target |
| pc_o | out | 32 | Current program counter |
| pc4_o | out | 32 | Current PC plus four |
| halted_o | out | 1 | Indicates processor is halted |
| misaligned_o | out | 1 | Indicates an unaligned control-transfer target |

## Behaviour
R1. The PC shall reset to zero when rst_n is low at a rising clock edge.
R2. The PC and halted flag shall reset to zero when core_hold_i is high at a rising clock edge.
R3. pc4_o shall continuously equal pc_o plus four.
R4. For JALR, the next PC shall equal alu_res_i with bit zero cleared.
R5. For JAL or a taken branch, the next PC shall equal the current PC plus imm_i.
R6. For all other instructions, the next PC shall equal the current PC plus four.
R7. When halt_i is asserted at a rising clock edge, the PC shall hold its value and halted_o shall become one.
R8. Once halted, the PC shall remain unchanged until reset or core hold.
R9. misaligned_o shall be one when a jump or taken branch target is not word-aligned.

## Corner cases
- Reset and core hold must clear the PC and halted flag.
- JALR must clear target address bit zero.
- A branch that is not taken must advance PC by four.
- A halt request must prevent normal PC advancement.
- A control-transfer target that is not a multiple of four must assert misaligned_o.

## Assumptions
- The processor uses 32-bit byte-addressed instructions.
- Normal instruction size is four bytes.
- Reset is active low and synchronous.
- Immediate generation and ALU target calculation are performed by other blocks.

## How it is tested
- Directed tests check reset, hold, sequential PC updates, jumps, branches and halt.
- Random tests check next-PC selection and alignment behaviour.
- Assertions and self-checking tests verify the PC and halted flag behaviour.
