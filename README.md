## LC\_code

This repository contains Verilog HDL implementations of various digital logic and FPGA lab exercises. The projects are organized by lab number and include tasks covering fundamental to advanced digital system design.

### 📁 Folder Structure

* **Lab3** – Basic arithmetic modules and practice exercises.
* **Lab4** – Signed adders, encoders, decoders, transmission lines, and Hamming code.
* **Lab 4 repeated** – Additional or revised implementations from Lab 4 (including encoders, decoders, multiplexers, etc.).
* **Lab5** – Latches, flip-flops, and sequential circuits (SR, D, JK, T flip-flops).
* **Lab7** – Application-focused modules: blinking circuits, frequency converters, and mini-games.
* **Lab8** – Multi-bit arithmetic circuits and timers.
* **Lab9** – Extended timer module.
* **Lab Plus** – Extra modules such as calculators, multipliers, and blinking circuits.

### 📄 Top-Level Files

* `module_extended.v` – Common or shared module used in multiple labs.
* `constraint_extended.xdc` – Xilinx Design Constraints file for FPGA pin mapping and clock configuration.
* `.gitignore` – Standard Git ignore file for Verilog and Vivado projects.

### 🛠️ Technologies

* **Language**: Verilog HDL
* **Tools**: Xilinx Vivado (suggested due to `.xdc` constraint files)
* **Target**: Likely FPGA boards (e.g., Basys3 or similar)

### 🚀 Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/Sin-a-H/LC_code.git
   ```
2. Open Vivado and create a new project.
3. Import the desired `.v` and `.xdc` files from the respective lab folders.
4. Synthesize, implement, and program to an FPGA board.

### 📚 Purpose

This repository is meant for learning and demonstrating concepts in digital design, including combinational logic, sequential circuits, finite state machines, and FPGA programming.

### 📬 Contact

For questions or collaboration, feel free to reach out via GitHub issues.

---
