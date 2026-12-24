# Energy-Efficient-Signed-MAC-FPGA
Energy-Efficient Signed Multiply Accumulate (MAC) Unit using Verilog HDL and FPGA.
# Energy-Efficient Low-Latency Signed Multiply-Accumulate (MAC) Unit

## Project Overview
This project focuses on the design and implementation of an energy-efficient, low-latency Signed Multiply-Accumulate (MAC) unit using Verilog HDL. The design integrates signed multiplication and accumulation operations and is evaluated using Xilinx Vivado.

## Objectives
- Design a signed multiplier using Verilog HDL.
- Implement an accumulator for arithmetic operations.
- Integrate multiplication and accumulation into a MAC architecture.
- Simulate the design using a Verilog testbench.
- Evaluate FPGA resource utilization through Vivado synthesis.

## Tools and Technologies
- **HDL:** Verilog
- **Design Tool:** Xilinx Vivado 2026.1
- **Target FPGA:** Xilinx Virtex-7 (xc7vx485tffg1157-1)
- **Concepts:** Digital Design, RTL Design, FPGA Synthesis, Signed Arithmetic

## Project Structure

```text
Energy-Efficient-Signed-MAC-FPGA/
│
├── RTL/
│   ├── accumulator.v
│   ├── energy_efficient.v
│   └── signed_multiplier.v
│
├── Testbench/
│   └── tb.v
│
├── Documentation/
│   └── Project_Report.docx
│
├── Reports/
│   └── utilization.rpt
│
└── README.md
```

## Design Modules

| Module | Description |
|---|---|
| Signed Multiplier | Performs signed multiplication |
| Accumulator | Performs accumulation of arithmetic results |
| Energy Efficient MAC | Integrates the multiplier and accumulator |
| Testbench | Used to simulate and verify the design |

## FPGA Synthesis Results

The following results were obtained from the Vivado synthesis utilization report.

| Resource | Utilization |
|---|---:|
| Slice LUTs | 17 |
| Slice Registers | 32 |
| DSP48E1 | 2 |
| Block RAM | 0 |
| Bonded IOB | 100 |
| BUFGCTRL | 1 |

Note: These are synthesis-stage utilization results, not final post-implementation measurements. Actual resource utilization may change after implementation and physical optimization.
 Simulation and Verification
A Verilog testbench (`tb.v`) is included to simulate the design and verify its arithmetic functionality.

## Future Improvements
- Perform detailed timing analysis.
- Generate and evaluate power reports.
- Optimize RTL architecture for lower resource utilization.
- Compare performance with alternative MAC architectures.
- Validate the design after FPGA implementation.

## Applications
- Digital Signal Processing (DSP)
- FPGA-based computing
- Embedded hardware systems
- Arithmetic processing units

## Project Domain
**Digital VLSI | RTL Design | FPGA Design | Verilog HDL**
