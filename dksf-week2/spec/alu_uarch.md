# Microarchitecture: RV32I ALU
Purpose: Computes arithmetic, logical, comparison and shift results for the processor execution unit.

## Sub-blocks
| Sub-block | Operations it serves | Inputs | Output |
|---|---|---|---|
| Arithmetic unit | ALU_ADD, ALU_SUB | a_i, b_i | Arithmetic result |
| Shift unit | ALU_SLL, ALU_SRL, ALU_SRA | a_i, b_i[4:0] | Shift result |
| Comparison unit | ALU_SLT, ALU_SLTU | a_i, b_i | Comparison result |
| Logic unit | ALU_XOR, ALU_OR, ALU_AND | a_i, b_i | Logical result |
| Result selector | All operations | op_i and operation results | res_o |

## Datapath
The two 32-bit operands a_i and b_i are supplied to the arithmetic, shift, comparison and logic operations. The operation selector op_i determines which operation is performed. For shift operations, only b_i[4:0] is used. The selected operation result is connected to the 32-bit output res_o. All operations are combinational and do not require a clock.

## Decisions
- A combinational design was chosen instead of a sequential design because the ALU must produce results without waiting for a clock.
- Only five bits of b_i are used for shifts because RV32I operates on 32-bit values.
- Signed comparison and arithmetic right shift use signed interpretation, while unsigned comparison uses unsigned interpretation.
- A case statement selects the result based on the ALU operation.

## Review questions
- Would separating the arithmetic and logic operations into independent hardware units improve timing or increase area?
