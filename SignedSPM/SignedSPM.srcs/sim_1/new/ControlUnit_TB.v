`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/18/2025 04:54:03 PM
// Design Name: 
// Module Name: ControlUnit_TB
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


module ControlUnit_TB();

    // Inputs
    reg clk;
    reg rst;
    reg StartBtn;
    reg ScrollLeftBtn;
    reg ScrollRightBtn;
    reg [7:0] A, B;

    // Outputs
    wire done;
    wire [6:0] Seg;
    wire [3:0] ActiveAnode;
    wire StartSignal;

    // Instantiate the Unit Under Test (UUT)
    ControlUnit uut (
        .clk(clk),
        .rst(rst),
        .StartBtn(StartBtn),
        .A(A),
        .B(B),
        .ScrollLeftBtn(ScrollLeftBtn),
        .ScrollRightBtn(ScrollRightBtn),
        .done(done),
        .Seg(Seg),
        .ActiveAnode(ActiveAnode),
        .StartSignal(StartSignal)
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk;  // 100 MHz clock

    initial begin
        // Initialize Inputs
        clk = 0;
        rst = 1;
        StartBtn = 0;
        ScrollLeftBtn = 0;
        ScrollRightBtn = 0;
        A = 0;
        B = 0;

        #20;
        rst = 0;

        // Apply test inputs
        A = 8'd15;
        B = 8'd12;
        #10
        
        StartBtn = 1;
        #10
        StartBtn = 0;
        
//        // Wait for multiplication to complete
//        wait (done == 1);
//        $display("Multiplication Done");

//        // Simulate scrolling right
//        pressButton(ScrollRightBtn);
//        #100;
//        pressButton(ScrollRightBtn);
//        #100;

//        // Simulate scrolling left
//        pressButton(ScrollLeftBtn);
//        #100;

        // Add delay to observe 7-segment outputs
        #1000;
    end

endmodule
