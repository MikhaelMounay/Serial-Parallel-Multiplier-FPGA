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
//    output done,
    output [6:0] Seg,
    output [3:0] ActiveAnode,
//    output StartSignal,
    output Product
    );
    
    wire StartSignal, ScrollLeftSignal, ScrollRightSignal;
    PushBtnDetector btn0(.clk(clk), .rst(rst), .x(StartBtn), .z(StartSignal));
    PushBtnDetector btn1(.clk(clk), .rst(rst), .x(ScrollLeftBtn), .z(ScrollLeftSignal));
    PushBtnDetector btn2(.clk(clk), .rst(rst), .x(ScrollRightBtn), .z(ScrollRightSignal));
    
    wire [15:0] Product;
    SPM spm(.clk(clk), .rst(rst), .start(StartSignal), .A(A), .B(B), .Product(Product), .done(done));
    
//    wire [6:0] Seg0, Seg1, Seg2, Seg3, Seg4;
//    DoubleDabble dd(.clk(clk), .rst(rst), .Product(Product), .Seg0(Seg0), .Seg1(Seg1), .Seg2(Seg2), .Seg3(Seg3), .Seg4(Seg4));
    wire [6:0] BCD[0:4];
    DoubleDabble dd(.clk(clk), .rst(rst), .Product(Product), .BCD0(BCD[0]), .BCD1(BCD[1]), .BCD2(BCD[2]), .BCD3(BCD[3]), .BCD4(BCD[4]));
    
    reg [1:0] windowStart;
    always @(posedge clk or posedge rst) begin
        if (rst) windowStart <= 0;
        else if (ScrollLeftSignal && windowStart - 1 < 0) windowStart <= windowStart - 1;
        else if (ScrollRightSignal && windowStart + 1 > 2) windowStart <= windowStart + 1;
    end
    
    // Seven Segment Selector
    wire clk_out;
    clockDivider #(250000) cd(.clk(clk), .rst(rst), .clk_out(clk_out));
    
    wire [1:0] segmentSelector;
    reg [3:0] num;
    
    counterModN #(2,4) mod2(.clk(clk_out), .reset(rst), .en(1'b1), .count(segmentSelector));
    
    always @(*) begin
        case(segmentSelector)
            2'b00: num = Product[15] == 1; // TODO: negative sign
            2'b01: num = BCD[windowStart];
            2'b10: num = BCD[windowStart + 1];
            2'b11: num = BCD[windowStart + 2];
        endcase
    end
    
    SevenSegDriver sevenSegOneDigit(
        .en(1'b1),
        .Switches(segmentSelector),
        .BCD(num),
        .Seg(Seg),
        .ActiveAnode(ActiveAnode)
    );
    
endmodule
