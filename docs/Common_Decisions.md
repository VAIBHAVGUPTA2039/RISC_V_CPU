# COMMON DECISION

- Reset Signal - For now, Synchronous Active-Low reset. In real designs often Asynchronous Assertion, Synchronous Deassertion is used. Will focus when i get to clock/rst infrastructure.
- Drive Signals on negedge in testbench.
- Use **$strobe** instead of **$display()** as it processes all NBA (Non-Blocking Assignments) before printing
-
## Reg-files
My register file has 32 registers (x0-x31), 64bit each. x0 is tied to 64'b0. 

- **Decision 1** : Reset signal is not required and assumed that user initialized registers to appropriate values before making use of them.

