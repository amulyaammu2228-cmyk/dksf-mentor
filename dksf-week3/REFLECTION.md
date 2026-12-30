# Week 3 reflection

1. The bug that a waveform showed you faster than the FAIL lines did, and what you saw: The SPI waveform showed that the final MISO bit was sampled incorrectly, causing the received data to become wrong.

2. Why x0 must be wired to zero, and what would break in real programs if it were not: x0 must always return zero because RISC-V uses it as a constant zero register. Otherwise arithmetic operations and program instructions could produce incorrect results.

3. One assertion you wrote, and the bug it would catch in someone else's design: I wrote an assertion to check that SCLK remains low whenever chip select is inactive. It catches incorrect SPI clock behaviour.

4. One thing you would do differently next week: Next week, I would study specifications more carefully, check waveforms earlier, and test each module after making small changes.

5. Hours spent: live 4  lab 6  reading 10
