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
    output [6:0] Seg0, Seg1, Seg2, Seg3, Seg4
    );
    
    reg [3:0] BCD0, BCD1, BCD2, BCD3, BCD4;
    reg [4:0] index;
    reg [19:0] BCDall;
    
    always @(posedge clk or posedge rst) begin
        
        if (rst) begin
            BCD0 <= 0;
            BCD1 <= 0;
            BCD2 <= 0;
            BCD3 <= 0;
            BCD4 <= 0;
            
            index <= 0;
        end
        else if (index < 16) begin
            {BCD4, BCD3, BCD2, BCD1, BCD0} = {BCD4, BCD3, BCD2, BCD1, BCD0} << 1;
            
            BCD1[0] <= Product[15 - index];
            
            if (BCD0 >= 5) BCD0 <= BCD0 + 3;
            if (BCD1 >= 5) BCD1 <= BCD1 + 3;
            if (BCD2 >= 5) BCD2 <= BCD2 + 3;
            if (BCD3 >= 5) BCD3 <= BCD3 + 3;
            if (BCD4 >= 5) BCD4 <= BCD4 + 3;
            
            index <= index + 1;
        end
        
    end
    
    SevenSegDriver sevenSegDriver0(.BCD(BCD0), .Seg(Seg0));
    SevenSegDriver sevenSegDriver1(.BCD(BCD1), .Seg(Seg1));
    SevenSegDriver sevenSegDriver2(.BCD(BCD2), .Seg(Seg2));
    SevenSegDriver sevenSegDriver3(.BCD(BCD3), .Seg(Seg3));
    SevenSegDriver sevenSegDriver4(.BCD(BCD4), .Seg(Seg4));
    
endmodule