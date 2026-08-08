# 2-to-4 Decoder using Verilog HDL

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulation](https://img.shields.io/badge/Simulation-Passed-brightgreen)
![Digital Logic](https://img.shields.io/badge/Digital%20Logic-Decoder-orange)

## 📌 Overview

This project implements a **2-to-4 Decoder** using **Verilog HDL**.

A decoder is a combinational digital circuit that converts an `n-bit` binary input into up to `2^n` output lines.

For a 2-to-4 Decoder:

* **2 input lines:** `A`, `B`
* **4 output lines:** `Y0`, `Y1`, `Y2`, `Y3`

For each input combination, exactly one output is HIGH.

## ⚙️ Working Principle

The decoder activates one output corresponding to the binary value of the inputs.

```text
AB = 00 → Y0 = 1
AB = 01 → Y1 = 1
AB = 10 → Y2 = 1
AB = 11 → Y3 = 1
```

All other outputs remain LOW.

## 🔢 Truth Table

| A | B | Y0 | Y1 | Y2 | Y3 |
| - | - | -- | -- | -- | -- |
| 0 | 0 | 1  | 0  | 0  | 0  |
| 0 | 1 | 0  | 1  | 0  | 0  |
| 1 | 0 | 0  | 0  | 1  | 0  |
| 1 | 1 | 0  | 0  | 0  | 1  |

## ⚙️ Logic Equations

```text
Y0 = A'B'
Y1 = A'B
Y2 = AB'
Y3 = AB
```

The corresponding Verilog implementation is:

```verilog
assign Y0 = ~A & ~B;
assign Y1 = ~A & B;
assign Y2 = A & ~B;
assign Y3 = A & B;
```

## 📂 Project Structure

```text
2-to-4-decoder/
│
├── decoder_2to4.v
├── decoder_2to4_tb.v
└── README.md
```

### Files Description

#### `decoder_2to4.v`

Contains the RTL implementation of the 2-to-4 Decoder.

#### `decoder_2to4_tb.v`

Contains the testbench used to verify all four possible input combinations.

#### `README.md`

Contains the documentation for the project.

## 🧪 Testbench

The testbench applies all possible combinations of inputs:

```text
00
01
10
11
```

For every input combination, the corresponding decoder output is verified.

The Verilog `$display` statement is used to display the simulation results.

## 📊 Simulation Output

```text
==========================================
          2-TO-4 DECODER TESTBENCH
==========================================
Time    A       B       Y0      Y1      Y2      Y3
------------------------------------------
10      0       0       1       0       0       0
20      0       1       0       1       0       0
30      1       0       0       0       1       0
40      1       1       0       0       0       1
------------------------------------------
Simulation completed successfully.
==========================================
```

## ▶️ How to Run the Simulation

### Using Icarus Verilog

Compile the design and testbench:

```bash
iverilog -o decoder_sim decoder_2to4.v decoder_2to4_tb.v
```

Run the simulation:

```bash
vvp decoder_sim
```

The simulation output will be displayed in the terminal.

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* ModelSim / QuestaSim
* Xilinx Vivado
* Git
* GitHub

## 🎯 Learning Objectives

This project demonstrates:

* Basic Verilog HDL
* Combinational logic design
* Decoder operation
* Boolean expressions
* AND and NOT gates
* RTL design
* Module instantiation
* Testbench development
* Simulation and verification
* Truth-table analysis
* GitHub project organization

## 💡 Applications

Decoders are commonly used in:

* Memory address decoding
* Instruction decoding
* Data routing
* Digital control circuits
* Microprocessors
* Microcontrollers
* Display systems
* Demultiplexing applications

## 🚀 Future Improvements

This project can be extended to:

* 3-to-8 Decoder
* 4-to-16 Decoder
* Decoder with Enable Input
* Priority Decoder
* Encoder/Decoder combination
* Multiplexer and Demultiplexer
* ALU building blocks

## 📜 License

This project is created for educational and learning purposes.

## 👨‍💻 Author

**Your Name**

GitHub: `https://github.com/your-username`

---

⭐ If you found this project useful, consider giving the repository a star!
