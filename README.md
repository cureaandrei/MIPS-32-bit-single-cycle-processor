# MIPS 32-bit Single-Cycle Processor

## **Overview**

This project is a hardware implementation of a **32-bit MIPS single-cycle processor**, designed and simulated entirely in **VHDL**. It models the classic MIPS datapath architecture, where every instruction is fetched, decoded, and executed within a single clock cycle.

The design was synthesized and deployed to an **FPGA** board, with a full RTL schematic generated to validate the architecture. The project demonstrates low-level understanding of digital systems, processor microarchitecture, and hardware description languages.

---

## **Features**

- Full 32-bit MIPS single-cycle datapath implemented in VHDL
- Support for core MIPS instruction types:
  - **R-type** — arithmetic and logical operations (ADD, SUB, AND, OR, SLT)
  - **I-type** — immediate operations and memory access (LW, SW, BEQ, ADDI)
  - **J-type** — unconditional jumps (J, JAL)
- Modular design with individually implemented and testable components
- RTL schematic generation for visual datapath verification
- Synthesized and deployed as a `.bit` bitstream to an FPGA board

---

## **Architecture**

### **Datapath Components**
- **Program Counter (PC)** — tracks the current instruction address
- **Instruction Memory** — stores and fetches instructions
- **Register File** — 32 general-purpose 32-bit registers
- **ALU (Arithmetic Logic Unit)** — executes arithmetic and logical operations
- **Data Memory** — handles load and store instructions
- **Sign Extender** — extends immediate values to 32 bits

### **Control Unit**
- Decodes instruction opcodes and generates control signals
- Manages ALU operation selection via ALU control logic
- Handles branching, memory read/write, and register write-back

---

## **Technologies Used**

- VHDL
- Vivado (synthesis, implementation, bitstream generation)
- FPGA (deployment target)

---

## **Project Files**

| File | Description |
|------|-------------|
| `src/` | VHDL source files for all processor components |
| `RTL_schematic.png` | Register Transfer Level schematic of the full datapath |
| `test_env.bit` | Compiled FPGA bitstream for hardware deployment |
| `MIPS32 data execution.docx` | Documentation of instruction execution flow |

---

## **Learning Objectives**

This project was created to deepen understanding of:

- Processor microarchitecture and the MIPS ISA
- Hardware description with VHDL
- Digital logic design and datapath construction
- FPGA synthesis and implementation workflows
- RTL design verification and simulation
