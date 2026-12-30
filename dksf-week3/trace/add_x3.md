# Trace: ADD x3, x1, x2 through Kalam-SoC

Name: Amulya    Date: 30-12-2026

The instruction, as the assembler writes it: `add x3, x1, x2`.

Before it runs:
- x1 = 10 (0x0000000A)
- x2 = 20 (0x00000014)

Its 32-bit instruction word in hexadecimal is `0x002081B3`.

Its fields (R-type format):

| Field | Binary value | Meaning |
|---|---|---|
| funct7 | 0000000 | ADD operation |
| rs2 | 00010 | x2 |
| rs1 | 00001 | x1 |
| funct3 | 000 | ADD |
| rd | 00011 | x3 |
| opcode | 0110011 | Register-register operation |

## Fetch

B1 (PC unit) holds the current program counter. For this example, assume the current PC is 0x00000018. The PC unit provides pc_o = 0x00000018 and pc4_o = 0x0000001C. B2 (instruction memory) reads the instruction stored at the current PC address and returns 0x002081B3. If B1 has a bug, the processor may fetch an instruction from the wrong address. If B2 has a bug, the wrong instruction word may be returned.

## Decode

B3 (decoder and control unit) examines the instruction fields. The opcode identifies an R-type register-register instruction. The funct3 and funct7 fields identify ADD. The important control signals are reg_we = 1, alu_src_a = SRC_A_RS1, alu_src_b = SRC_B_RS2, alu_op = ALU_ADD and wb_sel = WB_ALU. The signals mem_re, mem_we, branch, jal, jalr, illegal and halt_req are all 0. An immediate is not required for this instruction. If B3 has a bug, it may select the wrong ALU operation or fail to enable the destination register write.

## Register read

B5 (register file) reads two registers simultaneously using its two read ports. The first read address is rs1_i = 1, so rs1_data_o = 10. The second read address is rs2_i = 2, so rs2_data_o = 20. The destination register address is rd = 3. Both source values are available for the ALU. If B5 has a bug, incorrect operand values may reach the ALU, producing an incorrect result.

## Execute

B6 (ALU) receives the two register operands. The first operand is 10 from x1 and the second operand is 20 from x2. The control signal alu_op = ALU_ADD selects addition. Therefore, the ALU calculates 10 + 20 = 30, which is 0x0000001E. The ALU result is forwarded for write back. If B6 has a bug, the arithmetic result may be incorrect.

## Write back

The control signal reg_we = 1 enables register write back, and wb_sel = WB_ALU selects the ALU result. The destination register is rd = 3. At the rising clock edge, B5 writes 0x0000001E into x3. After the write, x3 contains 30. If the write enable, destination address or write data is incorrect, x3 will not receive the expected result.

## Next PC

B1 updates the PC at the next rising clock edge. Since this is a normal ADD instruction, jal = 0, jalr = 0 and branch = 0. Therefore, no jump or branch target is selected. The next PC is PC + 4 = 0x0000001C. If B1 has a bug, the processor may skip an instruction, repeat an instruction or fetch from an incorrect address.

B4 (immediate generator) may produce an immediate value, but it is not selected because alu_src_b = SRC_B_RS2. B7 (branch comparator) does not make a branch decision because branch = 0. B8 (load/store unit) is inactive because both mem_re and mem_we are 0.

Thus, the ADD instruction reads x1 and x2, adds their values, writes 30 into x3 and continues execution at the next sequential instruction.
