# Block: B4 SPI Transfer Controller
Purpose: Controls an 8-bit SPI transfer using a finite-state machine.

## Ports
| Name | Dir | Width | Description |
|---|---|---|---|
| clk | in | 1 | System clock |
| rst_n | in | 1 | Active-low synchronous reset |
| start_i | in | 1 | Starts a transfer when idle |
| tx_i | in | 8 | Transmit data byte |
| miso_i | in | 1 | Serial data input from SPI slave |
| busy_o | out | 1 | Indicates an active transfer |
| done_o | out | 1 | Indicates transfer completion |
| rx_o | out | 8 | Received data byte |
| sclk_o | out | 1 | SPI serial clock |
| mosi_o | out | 1 | SPI serial data output |
| cs_n_o | out | 1 | Active-low chip select |

## States
| State | What the outputs are in this state | How long it lasts |
|---|---|---|
| IDLE | busy=0, done=0, sclk=0, cs_n=1, mosi=0 | Until start_i is asserted |
| LEAD | busy=1, done=0, sclk=0, cs_n=0 | One cycle |
| HIGH | busy=1, done=0, sclk=1, cs_n=0 | One cycle |
| LOW | busy=1, done=0, sclk=0, cs_n=0 | One cycle per bit |
| TRAIL | busy=1, done=0, sclk=0, cs_n=0 | One cycle |
| DONE | busy=1, done=1, sclk=0, cs_n=1 | One cycle |

## Transitions
| From | Condition | To | Also happens at that edge |
|---|---|---|---|
| IDLE | start_i=1 | LEAD | Load tx_i, clear rx and bit counter |
| LEAD | Always | HIGH | Sample first MISO bit |
| HIGH | Always | LOW | Shift transmit register |
| LOW | cnt_q=7 | TRAIL | Complete final bit |
| LOW | cnt_q!=7 | HIGH | Increment counter and sample MISO |
| TRAIL | Always | DONE | Finish clock trailing phase |
| DONE | Always | IDLE | Return to idle |

## Behaviour
R1. The controller shall remain in IDLE after reset.
R2. A start request in IDLE shall load tx_i and begin a transfer.
R3. The controller shall transmit eight bits, most significant bit first, on mosi_o.
R4. The controller shall sample eight MISO bits and shift them into rx_o.
R5. The serial clock shall be high only in the HIGH state.
R6. Chip select shall be low during the transfer and high in IDLE and DONE.
R7. busy_o shall be high in every state except IDLE.
R8. done_o shall be high only in DONE.
R9. The controller shall return to IDLE after DONE.

## Corner cases
- A start request while busy must not restart the transfer.
- Reset during a transfer must return the controller to IDLE.
- The final MISO bit must be sampled exactly once.
- Chip select must remain inactive while idle.
- The serial clock must remain low when chip select is inactive.

## Assumptions
- Transfers are 8 bits long.
- Data is transmitted most significant bit first.
- The controller uses the system clock for state transitions.
- MISO is stable when sampled by the controller.

## How it is tested
- Directed tests check reset, start, completion and serial clock behaviour.
- Random tests check transmitted and received data.
- Assertions check chip-select and clock behaviour, start acceptance and completion.
