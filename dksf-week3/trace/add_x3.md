# Trace: ADD x3, x1, x2 through Kalam-SoC
<!-- A worked example of another instruction, in this same form: examples/trace_example_addi.md --> 
Name: <your name>    Date: <date>

The instruction, as the assembler writes it: `add x3, x1, x2`. Before it runs: x1 = <value>, x2 = <value>.
Its 32-bit word, in hex: <8 hex digits>. Its fields (decode it by hand, as in Week 2): <funct7, rs2, rs1, funct3, rd, opcode>

For each stage, write: which block (B1 to B8) does the work, which signals carry what values in THIS
instruction, and what would go wrong for this instruction if that block had a bug. At least 250 words.

## Fetch
<B1 holds the PC; the instruction memory returns the word at that address ...>

## Decode
<B3: which ctrl_t fields are set for ADD, and why ...>

## Register read
<B5: which registers are read, on which ports, and what values come out ...>

## Execute
<B6: which operation, which operands, the result ...>

## Write back
<what is written, where, and at which clock edge ...>

## Next PC
<B1: what the next PC is, and why it is not a jump ...>
