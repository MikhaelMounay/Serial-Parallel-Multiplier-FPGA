`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 02:02:02 PM
// Design Name: 
// Module Name: SevenSegDriver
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


module SevenSegDriver(
    input [3:0] BCD,
    output reg [6:0] Seg
    );
    
    always @(*) begin
        case(num)
            4'b0000: Seg = 7'b0000001;
            4'b0001: Seg = 7'b1001111;
            4'b0010: Seg = 7'b0010010;
            4'b0011: Seg = 7'b0000110;
            4'b0100: Seg = 7'b1001100;
            4'b0101: Seg = 7'b0100100;
            4'b0110: Seg = 7'b0100000;
            4'b0111: Seg = 7'b0001111;
            4'b1000: Seg = 7'b0000000;
            4'b1001: Seg = 7'b0000100;
            4'b1010: Seg = 7'b0001000;
            4'b1011: Seg = 7'b1100000;
            4'b1100: Seg = 7'b0110001;
            4'b1101: Seg = 7'b1000010;
            4'b1110: Seg = 7'b0110000;
            4'b1111: Seg = 7'b0111000;
            default: Seg = 7'b1111111;
         endcase
    end
    
endmodule
