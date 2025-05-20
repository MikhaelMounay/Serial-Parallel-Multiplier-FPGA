`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/20/2025 07:34:11 PM
// Design Name: 
// Module Name: VGA_system_Top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps
module VGA_System_Top(
    input wire sys_clk,          // FPGA system clock (usually 100MHz)
    input wire sys_rst,          // System reset
    input wire start_btn,        // Start button for computation
    input wire [7:0] input_A,    // First operand (8-bit)
    input wire [7:0] input_B,    // Second operand (8-bit)
    input wire scroll_left_btn,  // Button to scroll display left
    input wire scroll_right_btn, // Button to scroll display right
    
    // 7-segment display outputs
    output wire [0:6] seg,
    output wire [0:3] an,
    
    // VGA outputs
    output wire [0:2] vga_red,
    output wire [0:2] vga_green,
    output wire [0:1] vga_blue,
    output wire vga_hsync,
    output wire vga_vsync,
    output [1:0] window_start,
    output done
);

    // Internal signals
    //wire computation_done;
   // wire [0:1] window_start;

    // Instantiate the ControlUnit
    ControlUnit control_unit(
        .clk(sys_clk),
        .rst(sys_rst),
        .StartBtn(start_btn),
        .A(input_A),
        .B(input_B),
        .ScrollLeftBtn(scroll_left_btn),
        .ScrollRightBtn(scroll_right_btn),
        .done(done),
        .Seg(seg),
        .ActiveAnode(an),
        .windowStart(window_start),
        .red(vga_red),
        .green(vga_green),
        .blue(vga_blue),
        .hsync(vga_hsync),
        .vsync(vga_vsync)
    );

endmodule