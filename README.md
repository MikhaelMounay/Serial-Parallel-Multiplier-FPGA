                                                  ## CSCE2301/230 – Digital Design I – Spring 2025  

# Project 2: 8x8 Serial-Parallel Multiplier on FPGA (Scrolling Display)

## Overview

  This project implements an 8-bit signed Serial-Parallel Multiplier on an FPGA using Verilog. 
  The result is displayed in binary on four 7-segment displays, with scrollable output controlled by pushbuttons. 

## Objectives
  - Design a sequential 8x8 signed SPM.
  - Implement the multiplier and display logic on the Basys 3 FPGA.
  - Use control buttons and switches for user interaction.
  - Display the signed product (up to 5 digits) using 4-digit 7-segment displays, 
    while reserving the left most for the sign.

 ### Inputs
  - `SW7–SW0`  → Multiplier (8-bit signed)
  - `SW15–SW8` → Multiplicand (8-bit signed)
  - `BTNC`     → Start multiplication
  - `BTNL`     → Scroll left (show more significant bits)
  - `BTNR`     → Scroll right (show less significant bits)

###  Outputs
  - `LD0` → Lights up to indicate multiplication is complete
  - `7-Segment Displays (D3–D0)`:
    - `D3`: Sign (`-` for negative, blank for positive)
    - `D2–D0`: 3-bit binary slice of the product (scrollable)

## Project Components

  1. Block Diagram 
     - High-level schematic of system architecture showing datapath, control logic, multiplier, and display drivers. link: https://www.canva.com/design/DAGnEYQS77A/k8mEZOSjG7ItoiJnBfnk9Q/edit?utm_content=DAGnEYQS77A&utm_campaign=designshare&utm_medium=link2&utm_source=sharebutton 
  
  2. Logisim Simulations  
     - `display_driver.circ`: Simulates the logic driving the 7-segment display.  
     - `spm.circ`: Simulates the Serial-Parallel Multiplier logic.
  
  3. Verilog Design Files  
     - RTL-compliant code implementing the final SPM and control logic.
     - Modular and well-documented for synthesis on the Basys 3 FPGA.




