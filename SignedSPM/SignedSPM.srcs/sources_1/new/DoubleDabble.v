`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 02:31:19 PM
// Design Name: 
// Module Name: DoubleDabble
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


module DoubleDabble(
    input clk, rst,
    input [15:0] Product,
    output [6:0] BCD0, BCD1, BCD2, BCD3, BCD4
//    output [6:0] Seg0, Seg1, Seg2, Seg3, Seg4
    );
    
    reg [3:0] BCD0_reg, BCD1_reg, BCD2_reg, BCD3_reg, BCD4_reg;
    reg [4:0] index;
//    reg [19:0] BCDall;
    
    always @(posedge clk or posedge rst) begin
        
        if (rst) begin
            BCD0_reg <= 0;
            BCD1_reg <= 0;
            BCD2_reg <= 0;
            BCD3_reg <= 0;
            BCD4_reg <= 0;
            
            index <= 0;
        end
        else if (index < 16) begin
            {BCD4_reg, BCD3_reg, BCD2_reg, BCD1_reg, BCD0_reg} = {BCD4_reg, BCD3_reg, BCD2_reg, BCD1_reg, BCD0_reg} << 1;
            
            BCD0_reg[0] <= Product[15 - index];
            
            if (BCD0_reg >= 5) BCD0_reg <= BCD0_reg + 3;
            if (BCD1_reg >= 5) BCD1_reg <= BCD1_reg + 3;
            if (BCD2_reg >= 5) BCD2_reg <= BCD2_reg + 3;
            if (BCD3_reg >= 5) BCD3_reg <= BCD3_reg + 3;
            if (BCD4_reg >= 5) BCD4_reg <= BCD4_reg + 3;
            
            index <= index + 1;
        end
        
    end
    
//    SevenSegDriver sevenSegDriver0(.BCD(BCD0), .Seg(Seg0));
//    SevenSegDriver sevenSegDriver1(.BCD(BCD1), .Seg(Seg1));
//    SevenSegDriver sevenSegDriver2(.BCD(BCD2), .Seg(Seg2));
//    SevenSegDriver sevenSegDriver3(.BCD(BCD3), .Seg(Seg3));
//    SevenSegDriver sevenSegDriver4(.BCD(BCD4), .Seg(Seg4));
    
endmodule