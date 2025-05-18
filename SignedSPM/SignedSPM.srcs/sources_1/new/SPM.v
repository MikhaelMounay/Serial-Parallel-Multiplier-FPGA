`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 01:40:03 PM
// Design Name: 
// Module Name: SPM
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


module SPM(
    input clk, rst,
    input start,
    input [7:0] A, B,
    output reg [15:0] Product,
    output reg done
    );
    
    reg [7:0] A_reg, B_reg, B_shift_reg;
    reg [3:0] counter;
    reg state;
    
    always @(posedge clk or posedge rst) begin
        
        if (rst) begin
            done <= 0;
            A_reg <= 0;
            B_reg <= 0;
            B_shift_reg <= 0;
            Product <= 0;
            counter <= 0;
            state <= 0;
        end
        else if (start && state == 0) begin
            state <= 1;
            done <= 0;
            
            A_reg <= (A[7] & B[7]) ? (~A + 1) : A;
            B_reg <= (A[7] & B[7]) ? (~B + 1) : B;
            B_shift_reg <= (A[7] & B[7]) ? (~B + 1) : B;
            Product <= 0;
            
            counter <= 8;
        end
        else if (state) begin
            if (counter > 0) begin
                Product <= Product + (B_shift_reg[0] ? ({{8{A_reg[7]}}, A_reg} << (8 - counter)) : 0);
                
                B_shift_reg <= B_shift_reg[7] ? ({1'b1, B_shift_reg[7:1]}) : (B_shift_reg >> 1);
                counter <= counter - 1;
            end
            else begin
                done <= 1;
                state <= 0; 
            end
        end
        
    end
endmodule
