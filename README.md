# Lab 6 — Optimization
<!--
Replace every item in square brackets before submitting.
Keep this README focused on what the design does, how it is used, and how it was
verified.
-->
## Design Scope and Assumptions
- **In scope:** A forwarding unit to make instruction cycles run faster
- **Out of scope:** Any other optimization than forwarding and hazard detection units
- **Assumptions:** 32 bit data bus, conditions are ideal
- **Limitations:** Instruction memory limited to 256, registers limited to 32, data memory limited to 256.
## Requirements
| Requirement | Description | Verification Method |
|---|---|---|
| Forwarding Unit | Sends signals to forward muxes based on hazard presence | Test case, waveform, inspection |
| Forward Mux A | Takes signals from the forwarding unit and decides signal a into the ALU | Test case, waveform, inspection |
| Forward Mux B | Takes signals from the forwarding unit and decides signal b into the ALU | Test case, waveform, inspection |
| Hazard Detection Unit | Detects the use of a lw result immediately after load | Test case, waveform, inspection |
| Stall Mux | Takes signals from the hazard detection unit and flushes the control signals | Test case, waveform, inspection |

### Source Code
| File | Description |
|---|---|
| [`forwarding.v`](LINK_TO_IMPLEMENTATION_CODE) | Source code for forwarding module |
| [`forwardMuxA.v`](LINK_TO_COMPONENT_CODE) | Source code for forward mux A |
| [`forwardMuxB.v`](LINK_TO_TESTBENCH_CODE) | Source code for forward mux B |
| [`forward_unit.v`](LINK_TO_TESTBENCH_CODE) | Source code for forward unit |
| [`HDU.v`](LINK_TO_TESTBENCH_CODE) | Source code for hazard detection unit |
| [`HazardMux.v`](LINK_TO_TESTBENCH_CODE) | Source code for hazard mux |
| [`HDUTest_instr.mem`](LINK_TO_TESTBENCH_CODE) | HDU test instruction memory |
| [`instr.mem`](LINK_TO_TESTBENCH_CODE) | Optimization test instruction memory |
| [`mips_pipeline.v`](LINK_TO_TESTBENCH_CODE) | Source code for full mips pipeline |
| [`data.mem`](LINK_TO_TESTBENCH_CODE) | Data memory |

### Implementation Notes
- [Explain one important design decision.]
- [Identify any parameterization, reusable module, or interface convention.]
- [Document any deliberate simplification made for this lab.]
## Verification
### Verification Strategy
The design is verified using **[simulation, formal checks, hardware testing, or
another method]**.
Verification covers:
- [Normal operating case]
- [Boundary or maximum-value case]
- [Reset or initialization case]
- [Invalid, stalled, or exceptional case, if applicable]
### Testbench and Waveform
Save screenshots and waveform images in the repository's `images/` folder.
![Testbench or waveform](images/[testbench-screenshot-filename].png)
The testbench source is available [*here*](LINK_TO_TESTBENCH_CODE).
### Results
| Test Case | Expected Result | Observed Result | Status |
|---|---|---|---|
| TC-01 — [Name] | [Expected behavior] | [Observed behavior] | Pass / Fail |
| TC-02 — [Name] | [Expected behavior] | [Observed behavior] | Pass / Fail |
| TC-03 — [Name] | [Expected behavior] | [Observed behavior] | Pass / Fail |
## Reproduction Instructions
### Tools and Versions
- **Simulator / synthesis tool:** [Name and version]
- **Language / standard:** [Verilog/SystemVerilog version]
- **Operating system:** [macOS, Windows, Linux, or other]
- **Additional dependencies:** [List any required tools or libraries]
### Build and Run
```bash
# Replace these commands with the commands required for this lab.
[compile-command]
[run-command]
```
Expected output:
```text
[Paste a short representative output or result here.]
```
## Repository Organization
```text
.
├── README.md
├── images/
│ ├── [timing-diagram-filename].png
│ └── [testbench-screenshot-filename].png
├── [source-files]
└── [testbench-files]
```
## Known Issues and Future Improvements
- [Document any known issue, unverified behavior, or technical debt.]
- [Describe a realistic improvement or extension.]
