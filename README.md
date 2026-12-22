# DLCD-Custom-Register
Design and simulation of a 4-bit custom register using Verilog HDL.
# 4-Bit Custom Register using Verilog HDL

## Project Overview
This project implements a 4-bit custom register using Verilog HDL as part of the Digital Logic and Circuit Design (DLCD) course.

The register supports four different operations selected using control inputs.

## Features
- 4-bit register design.
- Hold operation – retains the previous register value.
- Complement operation – complements all register bits.
- Shift Right – shifts the register contents to the right.
- Shift Left – shifts the register contents to the left.
- Asynchronous reset to initialize the register.

## Project Files

| File Name | Description |
|---|---|
| `custom_register.v` | Verilog module implementing the 4-bit custom register. |
| `tb_custom_register.v` | Testbench used to simulate and verify the register operations. |

## Operations

The design supports the following operations:

1. Hold
2. Complement
3. Shift Right
4. Shift Left

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave (for waveform visualization)

## Simulation
The testbench generates clock signals, applies reset, and tests the different register operations using appropriate input combinations.

## Learning Outcomes
- Understanding sequential circuits.
- Implementing registers using Verilog HDL.
- Understanding shift operations and bitwise complement.
- Writing testbenches for digital circuit verification.
- Simulating and testing Verilog designs.

## Author
DLCD Project
