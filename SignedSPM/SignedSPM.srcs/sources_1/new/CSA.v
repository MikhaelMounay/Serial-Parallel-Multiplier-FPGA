`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/21/2025 04:21:08 AM
// Design Name: 
// Module Name: CSA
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


module CSA(
    input clk, rst,
    input A, B,
    output reg S
    );
    
    wire carry1;
    reg carry2;
    wire sum;
    
    assign sum = A ^ B ^ carry2;
    assign carry1 = (A & B) | (B & carry2) | (A & carry2);
    
    always @(posedge clk or posedge rst) begin
            if (rst) begin
                S <= 1'b0;
                carry2 <= 1'b0;
            end else begin
                S <= sum;
                carry2 <= carry1;
            end
        end
endmodule
