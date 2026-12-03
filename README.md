# 4-bit ALU Design and Verification using Verilog HDL

## Project Overview
This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL. It performs basic arithmetic and logical operations.

## Operations

| Select (sel) | Operation |
|---|---|
| 00 | Addition |
| 01 | Subtraction |
| 10 | Bitwise AND |
| 11 | Bitwise OR |

## Project Structure
- `rtl/alu.v` – Verilog ALU design
- `testbench/alu_tb.v` – Testbench for verification
- `waveform.png` – Simulation waveform

## Simulation Waveform

![4-bit ALU Simulation Waveform](waveform.png)

## Verification Results
All four operations were tested using a Verilog testbench.

- Addition: 3 + 2 = 5
- Subtraction: 5 - 2 = 3
- AND: 1100 AND 1010 = 1000
- OR: 1100 OR 1010 = 1110

## Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

## Author
Tanuja Kotlapure

Second Year B.Tech – Electronics and Telecommunication Engineering
