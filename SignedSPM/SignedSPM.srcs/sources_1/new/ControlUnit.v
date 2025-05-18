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
    output [6:0] Seg,
    output [3:0] ActiveAnode,
    output [1:0] windowStart
    );
    
    wire StartSignal, ScrollLeftSignal, ScrollRightSignal;
    PushBtnDetector btn0(.clk(clk_out), .rst(rst), .x(StartBtn), .z(StartSignal));
    PushBtnDetector btn1(.clk(clk_out), .rst(rst), .x(ScrollLeftBtn), .z(ScrollLeftSignal));
    PushBtnDetector btn2(.clk(clk_out), .rst(rst), .x(ScrollRightBtn), .z(ScrollRightSignal));
    
    wire [15:0] Product;
    SPM spm(.clk(clk), .rst(rst), .start(StartSignal), .A(A), .B(B), .Product(Product), .done(done));
    
    wire [3:0] BCD[0:4];
    DoubleDabble dd(.Product(Product), .BCD0(BCD[0]), .BCD1(BCD[1]), .BCD2(BCD[2]), .BCD3(BCD[3]), .BCD4(BCD[4]));
    
    // Seven Segment Selector & Scroller
    wire clk_out;
    clockDivider #(250000) clkdiv(.clk(clk), .rst(rst), .clk_out(clk_out));
    
    reg [1:0] windowStart;
    always @(posedge clk_out or posedge rst) begin
        if (rst) windowStart <= 0;
        else if (ScrollLeftSignal && windowStart > 0) windowStart <= windowStart - 1;
        else if (ScrollRightSignal && windowStart < 2) windowStart <= windowStart + 1;
    end
    
    wire [1:0] segmentSelector;
    reg [3:0] num;
    reg enabledSeg;
    
    counterModN #(2,4) mod2(.clk(clk_out), .reset(rst), .en(1'b1), .count(segmentSelector));
    
    always @(*) begin
        case(segmentSelector)
            2'b00: begin
                num = BCD[4 - windowStart - 2];
                enabledSeg = 1;
            end
            2'b01: begin
                num = BCD[4 - windowStart - 1];
                enabledSeg = 1;
            end
            2'b10: begin
                num = BCD[4 - windowStart];
                enabledSeg = 1;
            end
            2'b11: begin
                num = Product[15] == 1 ? 15 : 0; // Encoding 15 as the negative sign in the SevenSegDriver
                enabledSeg = Product[15] == 1 ? 1 : 0;
            end
        endcase
    end
    
    SevenSegDriver sevenSegOneDigit(
        .en(enabledSeg),
        .Switches(segmentSelector),
        .BCD(num),
        .Seg(Seg),
        .ActiveAnode(ActiveAnode)
    );
    
endmodule
