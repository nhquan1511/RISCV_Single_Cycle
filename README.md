# RISC-V Single-Cycle CPU

A 32-bit RISC-V processor designed in SystemVerilog using a single-cycle architecture. This project serves as the foundation for the subsequent five-stage pipelined CPU.

## Architecture

Each instruction completes all five operations within one clock cycle, without intermediate pipeline registers:

- **IF (Instruction Fetch):** Fetches the instruction from instruction memory.
- **ID (Instruction Decode):** Decodes the instruction and reads source registers.
- **EX (Execute):** Performs arithmetic, logical operations, and address calculation.
- **MEM (Memory Access):** Handles load and store operations.
- **WB (Write Back):** Writes the result to the register file.

## Features

- RV32I integer instruction support.
- Separate instruction and data memories.
- Misaligned memory access support, including accesses across two memory words.
- Single-cycle instruction execution without pipeline forwarding, stalls, or flushing.

## Tools

- SystemVerilog: RTL design.
- Quartus Prime Pro: FPGA compilation and timing analysis.
- Synopsys VCS: Functional simulation.
- Synopsys Verdi: Waveform analysis and debugging.

## Performance Results

| Metric | Result |
|---|---:|
| Maximum Clock Frequency (Fmax) | 77.46 MHz |
| Minimum Clock Period | 12.91 ns |
| Architectural CPI | 1.00 |
| Architectural IPC | 1.00 |
| Theoretical Peak Throughput | 77.46 MIPS |

The reported Fmax was obtained using Quartus Prime Pro under the matched FPGA device, Quartus version, and memory capacity used for comparison with the pipelined CPU.

## Limitations

- The entire instruction execution path must fit within one clock cycle.
- Clock frequency is limited by the critical timing path.
- Instructions cannot overlap in execution, unlike a pipelined architecture.
