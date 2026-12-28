# Debug log - Week 2

## Bug 1: Duplicate immediate format case

Date: 2026-12-28
Block: imm_gen
Found by: Verilator simulation

Symptom: Verilator reported: unique case, but multiple matches found for 3'h0.

Hypothesis: I suspected that the immediate type selection was matching more than one case item.

Root cause: IMM_I was declared twice inside the unique case statement.

Fix: Removed the duplicate case item and kept only one entry for each immediate format.

Proof: The imm_gen checker passed 10030/10030 checks with seed 1 and passed additional tests with seeds 7 and 42.

Lesson: Always check for duplicate case items when using unique case statements.

## Bug 2: Incorrect ALU operations

Date: 2026-12-28
Block: alu
Found by: Code review and ALU checker

Symptom: SLL and SLTU were incomplete, SLT used unsigned comparison, and SRA used a logical right shift.

Hypothesis: I suspected that the shift and comparison operations needed corrections to follow RV32I behaviour.

Root cause: The shift-left and unsigned comparison operations were unfinished. Signed comparison and arithmetic right shift were implemented incorrectly.

Fix: Implemented left shift, unsigned comparison, signed comparison, and arithmetic right shift correctly.

Proof: The ALU checker passed 11000/11000 checks with seed 1 and passed additional tests with seeds 7 and 42.

Lesson: Signed and unsigned operations must be handled carefully in processor design.
