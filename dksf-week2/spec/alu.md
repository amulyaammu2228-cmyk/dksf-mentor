# Block: RV32I Arithmetic Logic Unit (ALU)
Purpose: Performs arithmetic, comparison, logical and shift operations for the RV32I processor.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| a_i | in | 32 | First operand |
| b_i | in | 32 | Second operand and shift amount |
| op_i | in | 4 | ALU operation selected by the decoder |
| res_o | out | 32 | Result of the selected operation |

## Behaviour
R1. ALU_ADD shall add a_i and b_i modulo 2^32.
R2. ALU_SUB shall subtract b_i from a_i modulo 2^32.
R3. ALU_SLL shall shift a_i left by b_i[4:0], filling zeros.
R4. ALU_SRL shall shift a_i right logically by b_i[4:0].
R5. ALU_SRA shall shift a_i right arithmetically, preserving its sign.
R6. ALU_SLT shall return 1 when a_i is less than b_i as signed values.
R7. ALU_SLTU shall return 1 when a_i is less than b_i as unsigned values.
R8. ALU_XOR shall perform bitwise exclusive OR.
R9. ALU_OR shall perform bitwise OR.
R10. ALU_AND shall perform bitwise AND.

## Corner cases
- Addition and subtraction overflow wrap modulo 2^32.
- Shift amounts use only the lower five bits of b_i.
- Signed comparisons must handle negative operands correctly.
- Arithmetic right shift must preserve the sign bit.
- An unsupported operation returns zero.

## Assumptions
- The operation input uses alu_op_e from rv32i_pkg.
- The ALU is combinational and has no clock.
- The decoder supplies a valid operation.

## How it is tested
- R1 and R2: Random arithmetic tests.
- R3 and R4: Shift tests with different shift amounts.
- R5: Arithmetic shift tests with positive and negative operands.
- R6 and R7: Signed and unsigned comparison tests.
- R8, R9 and R10: Bitwise operation tests.
