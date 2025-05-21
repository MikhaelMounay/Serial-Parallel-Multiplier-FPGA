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


module SPM_quick (
    input clk, rst,
    input start,
    input [7:0] A, B,
    output reg [15:0] Product,
    output reg done
    );
    
    reg [7:0] A_reg;
    reg [7:0] B_reg;
    reg sign;
    reg [3:0] counter;
    reg state;
    
    always @(posedge clk or posedge rst) begin
        
        if (rst) begin
            done <= 0;
            A_reg <= 0;
            B_reg <= 0;
            Product <= 0;
            counter <= 0;
            state <= 0;
        end
        else if (start && state == 0) begin
            state <= 1;
            done <= 0;
            
            A_reg <= A[7] ? (~A + 1) : A;
            B_reg <= B[7] ? (~B + 1) : B;
            sign <= A[7] ^ B[7];
            // A_reg <= {{8{A[7]}}, A}; // with A as [15:0] not [7:0]
            // B_reg <= B;
            Product <= 0;
            
            counter <= 8;
        end
        else if (state) begin
            if (counter > 0) begin
                Product <= Product + (B_reg[0] ? ({{8{A_reg[7]}}, A_reg} << (8 - counter)) : 0);
                // Product <= Product + (B_reg[0] ? (A_reg << (8 - counter)) : 0);
                
                B_reg <= {B_reg[7], B_reg[7:1]};
                counter <= counter - 1;
            end
            else begin
                Product <= sign ? (~Product + 1) : Product;
                done <= 1;
                state <= 0; 
            end
        end
        
    end
endmodule
