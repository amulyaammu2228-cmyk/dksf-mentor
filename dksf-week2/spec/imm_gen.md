# Block: RV32I Immediate Generator
Purpose: Extracts and reconstructs instruction immediate values for the processor execution unit.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| insn_i | in | 32 | Complete 32-bit instruction |
| imm_type_i | in | 3 | Immediate format selected by the decoder |
| imm_o | out | 32 | Reconstructed 32-bit immediate value |

## Behaviour
R1. IMM_I shall extract insn_i[31:20] and sign-extend it to 32 bits.
R2. IMM_S shall combine insn_i[31:25] and insn_i[11:7] and sign-extend the result.
R3. IMM_B shall reconstruct the branch immediate from instruction bits and set bit zero to zero.
R4. IMM_U shall place insn_i[31:12] in the upper 20 bits and fill the lower 12 bits with zeros.
R5. IMM_J shall reconstruct the jump immediate from instruction bits and set bit zero to zero.
R6. I, S, B and J immediates shall be sign-extended using insn_i[31].
R7. An unsupported immediate format shall produce zero.

## Corner cases
- Negative immediates require correct sign extension.
- Positive immediates must not be incorrectly sign-extended.
- B-type and J-type immediate bits are stored in scrambled positions.
- B-type and J-type offsets are always even.
- U-type immediate has twelve zero lower bits.

## Assumptions
- The decoder supplies a valid imm_type_e value.
- The instruction input is 32 bits wide.
- Opcode decoding is handled by another block.
- The block is combinational and has no clock.

## How it is tested
- R1: Random I-type immediate tests.
- R2: Random S-type immediate tests.
- R3: Branch immediate reconstruction tests.
- R4: Upper immediate reconstruction tests.
- R5: Jump immediate reconstruction tests.
- R6: Positive and negative immediate tests.
- R7: Default case test.
