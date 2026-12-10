# Synchronous FIFO Design and Verification using Verilog

## 1. Project Overview

This project implements and verifies a **Synchronous First-In First-Out (FIFO)** memory using Verilog HDL.

A FIFO is a hardware data buffer that follows the First-In First-Out principle. The first data written into the FIFO is the first data read from it.

The design supports write and read operations, full and empty status detection, and protection against overflow and underflow.

## 2. Project Objectives

- Design a synchronous FIFO using Verilog HDL.
- Implement read and write pointer logic.
- Implement FIFO full and empty detection.
- Prevent FIFO overflow and underflow.
- Verify FIFO functionality using a Verilog testbench.
- Analyze simulation waveforms using GTKWave.

## 3. Design Specifications

| Parameter | Value |
|---|---|
| Design type | Synchronous FIFO |
| HDL | Verilog |
| Data width | 8 bits |
| Address width | 2 bits |
| FIFO depth | 4 entries |
| Clock | Single clock |
| Reset | Active-high asynchronous reset |
| Simulation tool | Icarus Verilog |
| Waveform tool | GTKWave |

## 4. FIFO Architecture

The FIFO consists of the following components:

- **Memory:** Stores the input data.
- **Write Pointer:** Identifies the location where new data is written.
- **Read Pointer:** Identifies the location from which data is read.
- **Counter:** Tracks the number of stored entries.
- **Full Flag:** Indicates that the FIFO cannot accept another write.
- **Empty Flag:** Indicates that the FIFO contains no valid data.

## 5. Input and Output Signals

| Signal | Direction | Description |
|---|---|---|
| clk | Input | Clock signal |
| rst | Input | Active-high reset |
| wr_en | Input | Write enable |
| rd_en | Input | Read enable |
| data_in | Input | 8-bit input data |
| data_out | Output | 8-bit output data |
| full | Output | FIFO full status |
| empty | Output | FIFO empty status |

## 6. Project Files

```text
Synchronous-FIFO/
│
├── sync_fifo.v
├── tb_sync_fifo.v
├── README.md
├── fifo.vcd
└── simulation_output.txt
```

- `sync_fifo.v` – FIFO RTL design.
- `tb_sync_fifo.v` – Verilog testbench.
- `README.md` – Project documentation.
- `fifo.vcd` – Simulation waveform file.
- `simulation_output.txt` – Simulation results.

## 7. Verification and Test Scenarios

The FIFO design is tested using a Verilog testbench.

| Test Case | Description |
|---|---|
| Test 1 | Verify FIFO empty status after reset |
| Test 2 | Write data into FIFO |
| Test 3 | Verify FIFO full condition |
| Test 4 | Check overflow protection |
| Test 5 | Read data in FIFO order |
| Test 6 | Verify FIFO empty condition after reading |
| Test 7 | Check underflow protection |

## 8. Simulation Instructions

### Step 1: Compile the Verilog files

```bash
iverilog -o fifo_test sync_fifo.v tb_sync_fifo.v
```

### Step 2: Run the simulation

```bash
vvp fifo_test
```

### Step 3: View the waveform

```bash
gtkwave fifo.vcd
```

## 9. Expected Simulation Results

```text
PASS: Reset test
PASS: Full condition
PASS: Overflow blocked
Read data = 11
Read data = 22
Read data = 33
Read data = 44
PASS: Empty condition
PASS: Underflow blocked
FIFO TEST COMPLETED
```

*Note: These are the expected results for the provided directed testbench. Replace this section with your actual simulation output after running the test.*

## 10. Key Concepts Learned

- Verilog RTL design
- Synchronous digital design
- FIFO architecture
- Read and write pointer management
- Memory arrays
- Status flag generation
- Testbench development
- Functional simulation
- Waveform analysis

## 11. Future Improvements

- Add simultaneous read and write verification.
- Add reset-during-operation testing.
- Implement a self-checking testbench.
- Add SystemVerilog assertions.
- Add functional coverage.
- Explore formal verification.

## 12. Applications

FIFO buffers are commonly used in:

- Processor and GPU data paths.
- Data buffering between hardware modules.
- Communication interfaces.
- Memory controllers.
- Digital signal processing systems.

## 13. Author

**Project:** Synchronous FIFO Design and Verification  
**Language:** Verilog HDL  
**Focus:** ASIC RTL Design and Functional Verification
