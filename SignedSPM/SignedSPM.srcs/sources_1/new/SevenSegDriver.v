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
    input en,
    input [0:1] Switches,
    input [3:0] BCD,
    output reg [6:0] Seg,
    output reg [3:0] ActiveAnode
    );
    
    always @(*) begin
       if(en == 1'b1 & Switches == 2'b00)
            ActiveAnode = 4'b0111;
       else if (en == 1'b1 && Switches == 2'b01)
            ActiveAnode = 4'b1011;
       else if (en == 1'b1 & Switches == 2'b10)
            ActiveAnode = 4'b1101;
       else if (en == 1'b1 & Switches == 2'b11)
            ActiveAnode = 4'b1110;
       else
            ActiveAnode = 4'b1111;
    end
    
    always @(*) begin
        case(BCD)
            4'd0: Seg = 7'b0000001;
            4'd1: Seg = 7'b1001111;
            4'd2: Seg = 7'b0010010;
            4'd3: Seg = 7'b0000110;
            4'd4: Seg = 7'b1001100;
            4'd5: Seg = 7'b0100100;
            4'd6: Seg = 7'b0100000;
            4'd7: Seg = 7'b0001111;
            4'd8: Seg = 7'b0000000;
            4'd9: Seg = 7'b0000100;
            // 4'd10: Seg = 7'b0001000;
            // 4'd11: Seg = 7'b1100000;
            // 4'd12: Seg = 7'b0110001;
            // 4'd13: Seg = 7'b1000010;
            // 4'd14: Seg = 7'b0110000;
            // 4'd15: Seg = 7'b0111000;
            4'd15: Seg = 7'b1111110; // Negative Sign
         endcase
    end
    
endmodule
