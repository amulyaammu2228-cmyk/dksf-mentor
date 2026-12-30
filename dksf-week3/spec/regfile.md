# Block: B5 Register File
Purpose: Stores 32 general-purpose 32-bit registers and provides two simultaneous read ports and one write port.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| clk | in | 1 | Rising-edge clock |
| rst_n | in | 1 | Active-low synchronous reset |
| rs1_i | in | 5 | Address of first source register |
| rs2_i | in | 5 | Address of second source register |
| rs1_data_o | out | 32 | Data read from first source register |
| rs2_data_o | out | 32 | Data read from second source register |
| we_i | in | 1 | Register write enable |
| rd_i | in | 5 | Destination register address |
| rd_data_i | in | 32 | Data to write into destination register |

## Behaviour
R1. The register file shall contain 32 registers, x0 through x31, each 32 bits wide.
R2. Register x0 shall always read as zero, regardless of write attempts.
R3. The first read port shall provide the value selected by rs1_i combinationally.
R4. The second read port shall provide the value selected by rs2_i combinationally.
R5. Both read ports shall operate simultaneously and independently.
R6. When rst_n is low at a rising clock edge, all 32 registers shall be cleared to zero.
R7. When rst_n is high and we_i is high, rd_data_i shall be written into the register selected by rd_i at the rising clock edge, except when rd_i is zero.
R8. When we_i is low, no register shall be written.

## Corner cases
- Reading x0 from either read port must always return zero.
- Writing to x0 must not change its value.
- Both read ports may access the same register simultaneously.
- Reset and write enable asserted together must give reset priority.
- Reading a register immediately after a write must return the updated value after the rising edge.

## Assumptions
- Reset is active low and synchronous.
- Register reads are combinational.
- Register writes occur only at the rising clock edge.
- Register addresses are valid 5-bit values.

## How it is tested
- Directed tests check reset, x0 behaviour, and normal writes.
- Random tests check simultaneous reads and writes across the register array.
- Assertions check that x0 remains zero and that read outputs match selected registers.
