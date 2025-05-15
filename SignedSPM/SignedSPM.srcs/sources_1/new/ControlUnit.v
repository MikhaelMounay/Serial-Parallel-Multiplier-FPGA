`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 02:25:28 PM
// Design Name: 
// Module Name: ControlUnit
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


module ControlUnit(
    input clk, rst,
    input StartBtn,
    input [7:0] A, B,
    input ScrollLeftBtn, ScrollRightBtn,
    output done,
    output [6:0] DisplaySeg0, DisplaySeg1, DisplaySeg2, DisplaySeg3,
    output reg [3:0] ActiveAnode
    );
    
    wire StartSignal, ScrollLeftSignal, ScrollRightSignal;
    PushBtnDetector btn0(.clk(clk), .rst(rst), .x(StartBtn), .z(StartSignal));
    PushBtnDetector btn1(.clk(clk), .rst(rst), .x(ScrollLeftBtn), .z(ScrollLeftSignal));
    PushBtnDetector btn2(.clk(clk), .rst(rst), .x(ScrollRightBtn), .z(ScrollRightSignal));
    
    reg [15:0] Product;
    SPM spm(.clk(clk), .rst(rst), .start(StartSignal), .A(A), .B(B), .Product(Product), .done(done));
    
    reg [6:0] Seg0, Seg1, Seg2, Seg3, Seg4;
    DoubleDabble dd(.clk(clk), .rst(rst), .Product(Product), .Seg0(Seg0), .Seg1(Seg1), .Seg2(Seg2), .Seg3(Seg3), .Seg4(Seg4));
    
    reg [1:0] windowStart;
    always @(ScrollLeftSignal or ScrollRightSignal) begin
        if (ScrollLeftSignal) windowStart = (windowStart - 1 < 0) ? windowStart : (windowStart - 1);
        
        if (ScrollRightSignal) windowStart = (windowStart + 1 > 2) ? windowStart : (windowStart + 1);
    end
    
    always @(posedge clk or posedge rst) begin
        windowStart <= 0;
    end    
    
endmodule
