# FIFO using Verilog

## Description

This is a beginner Verilog project that implements a simple FIFO (First-In, First-Out) memory.

The first data written into the FIFO is the first data read from it.

## Inputs
- CLK
- RESET
- WRITE_EN
- READ_EN
- DATA_IN

## Outputs
- DATA_OUT
- FULL
- EMPTY

## Operation
- WRITE_EN = 1 → Write data
- READ_EN = 1 → Read data
- FULL = 1 → FIFO is full
- EMPTY = 1 → FIFO is empty
