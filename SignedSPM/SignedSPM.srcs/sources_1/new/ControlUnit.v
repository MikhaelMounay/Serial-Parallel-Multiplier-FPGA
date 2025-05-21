`timescale 1ns / 1ps

module ControlUnit(
    input clk, rst,
    input StartBtn,
    input [7:0] A, B,
    input ScrollLeftBtn, ScrollRightBtn,
    output done,
    output [6:0] Seg,
    output [3:0] ActiveAnode,
    output [1:0] windowStart, 
    output [2:0] red,     // Make sure this matches the VGADisplay output width
    output [2:0] green,   // Make sure this matches the VGADisplay output width
    output [1:0] blue,    // Make sure this matches the VGADisplay output width
    output wire hsync,
    output wire vsync
);
    
    // Clock divider for pushbutton detection
    wire clk_out;
    clockDivider #(250000) clkdiv(.clk(clk), .rst(rst), .clk_out(clk_out));
    
    // Push Button signal detection
    wire StartSignal, ScrollLeftSignal, ScrollRightSignal;
    PushBtnDetector btn0(.clk(clk_out), .rst(rst), .x(StartBtn), .z(StartSignal));
    PushBtnDetector btn1(.clk(clk_out), .rst(rst), .x(ScrollLeftBtn), .z(ScrollLeftSignal));
    PushBtnDetector btn2(.clk(clk_out), .rst(rst), .x(ScrollRightBtn), .z(ScrollRightSignal));
    
    // Sequential Product Multiplier implementation
    wire [15:0] Product;
    SPM spm(.clk(clk), .rst(rst), .start(StartSignal), .A(A), .B(B), .Product(Product), .done(done));
    
    // Double Dabble converter for BCD representation
    wire [3:0] BCD[0:4];
    DoubleDabble dd(.Product(Product), .BCD0(BCD[0]), .BCD1(BCD[1]), .BCD2(BCD[2]), .BCD3(BCD[3]), .BCD4(BCD[4]));
    
    // Window start control for scrolling through digits
    reg [1:0] windowStart_reg;
    always @(posedge clk_out or posedge rst) begin
        if (rst) 
            windowStart_reg <= 0;
        else if (ScrollLeftSignal && windowStart_reg > 0) 
            windowStart_reg <= windowStart_reg - 1;
        else if (ScrollRightSignal && windowStart_reg < 2) 
            windowStart_reg <= windowStart_reg + 1;
    end
    
    assign windowStart = windowStart_reg;
    
    // Seven segment display control
    wire [1:0] segmentSelector;
    reg [3:0] num;
    reg enabledSeg;
    
    counterModN #(2,4) mod2(.clk(clk_out), .reset(rst), .en(1'b1), .count(segmentSelector));
    
    always @(*) begin
        case(segmentSelector)
            2'b00: begin
                num = BCD[4 - windowStart_reg - 2];
                enabledSeg = 1;
            end
            2'b01: begin
                num = BCD[4 - windowStart_reg - 1];
                enabledSeg = 1;
            end
            2'b10: begin
                num = BCD[4 - windowStart_reg];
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
    
    // VGA Display control - make sure the port widths match
    VGADisplay vdisplay(
        .clk(clk),
        .rst(rst),
        .bcd0(BCD[4]), 
        .bcd1(BCD[3]), 
        .bcd2(BCD[2]), 
        .bcd3(BCD[1]), 
        .bcd4(BCD[0]),
       // .A(A), .B(B),
        .windowStart(windowStart),
        .vgaRed(red),        // Make sure these match the VGADisplay module
        .vgaGreen(green),    // Make sure these match the VGADisplay module
        .vgaBlue(blue),      // Make sure these match the VGADisplay module
        .Hsync(hsync),
        .Vsync(vsync)
    );
endmodule
