# Debug log - Week 3

Log every real bug you find: at least three this week (there are four planted ones). Write the
Hypothesis BEFORE you look at the code. A waveform is often the best Proof: say which signal, which
cycle.


## Bug 1: Extra MISO sampling
Date: 2026-12-30    Block: spi_xfer    Found by: checker
Symptom: FAIL cycle=23, got rx_o=78, expected rx_o=3c.
Hypothesis: Receiver may be sampling one extra MISO bit.
Root cause: MISO was sampled in every LOW state, including the final LOW state.
Fix: Disabled MISO sampling when cnt_q == 7.
Proof: spi_xfer passed 4081/4081 cycles with seeds 1, 7 and 42.
Lesson: Count data samples carefully and avoid an extra sample.


## Bug 2: Early FSM termination
Date: 2026-12-30    Block: spi_xfer    Found by: checker
Symptom: FAIL cycle=21, got sclk_o=0, expected sclk_o=1. Cycle 22 also showed early DONE.
Hypothesis: FSM may be entering TRAIL before completing all eight bits.
Root cause: LOW state transitioned to TRAIL when cnt_q was 6.
Fix: Changed the transition condition to cnt_q == 7.
Proof: spi_xfer passed 4081/4081 cycles with seeds 1, 7 and 42.
Lesson: Verify counter values and FSM transitions together.

## Bug 3: PC halted flag not reset
Date: 2026-12-30    Block: pc_unit    Found by: code inspection
Symptom: halted_q was not assigned in the reset branch, so its reset value was not guaranteed.
Hypothesis: The PC unit may not properly clear its halted status after reset.
Root cause: halted_q was missing from the synchronous reset assignments.
Fix: Added halted_q <= 1'b0 in the reset branch.
Proof: pc_unit passed 4026/4026 cycles.
Lesson: Reset every sequential control register explicitly.
