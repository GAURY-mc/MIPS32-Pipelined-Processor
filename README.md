# 5-Stage Pipelined MIPS32 Processor (Verilog)

## Project Overview

This project implements a 32-bit MIPS processor using a 5-stage pipelined architecture in Verilog.

The processor executes arithmetic and logical instructions through standard pipeline stages similar to a real CPU. The design is simulated using a Verilog simulator such as Icarus Verilog or ModelSim.

---

## Architecture

The processor is divided into the following five pipeline stages:

1. IF (Instruction Fetch)
   Fetches the instruction from memory using the Program Counter (PC).

2. ID (Instruction Decode)
   Decodes the instruction and reads the required registers.

3. EX (Execute)
   Performs ALU operations such as ADD, SUB, AND, OR, etc.

4. MEM (Memory Access)
   Accesses data memory for load and store instructions.

5. WB (Write Back)
   Writes the result back into the register file.

---

## Features

* 32-bit architecture
* 32 general-purpose registers
* Instruction memory
* Data memory
* Basic ALU operations
* HALT instruction support
* Fully pipelined execution

---

## Supported Instructions

* ADD
* SUB
* AND
* OR
* SLT
* MUL
* ADDI
* LW
* SW
* HLT

---

## Project Structure

```
MIPS32-Pipelined-Processor/
│
├── pipe_MIPS32.v        # Main processor module
├── test_mips32_tb.v     # Testbench file
├── README.md            # Project documentation
└── .gitignore           # Ignore simulation files
```

---

## How to Run (Using Icarus Verilog)

Step 1: Compile

```
iverilog -o mips.out pipe_MIPS32.v test_mips32_tb.v
```

Step 2: Run Simulation

```
vvp mips.out
```

Step 3: View Waveform (Optional)

```
gtkwave mips.vcd
```

---

## Sample Test Program

The testbench executes the following instructions:

```
ADDI R1, R0, 10
ADDI R2, R0, 20
ADDI R3, R0, 25
ADD  R4, R1, R2
ADD  R5, R4, R3
HLT
```

Expected register values after execution:

```
R1 = 10
R2 = 20
R3 = 25
R4 = 30
R5 = 55
```

---

## Output

* Correct arithmetic execution
* Pipeline stage transitions visible in waveform
* Processor halts on HLT instruction

---

## Educational Purpose

This project demonstrates:

* CPU architecture design
* Pipeline implementation
* Instruction execution flow
* Register file handling
* Basic processor simulation

It is intended for academic learning and understanding of processor design concepts.

---

## Future Improvements

* Hazard detection and forwarding
* Branch prediction
* Cache implementation
* FPGA synthesis
* Performance analysis

---

## Author

Gaury Nandana
