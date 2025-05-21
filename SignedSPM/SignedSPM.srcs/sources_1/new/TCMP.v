`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/21/2025 04:19:34 AM
// Design Name: 
// Module Name: TCMP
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


module TCMP(
    input clk, rst,
    input A,
    output reg S
    );
    
    reg z;
    
    wire T = A | z;
    
    always @(posedge clk or posedge rst) begin
        if(rst) begin
            S <= 1'b0;
            z <= 1'b0;
        end else begin
            S <= A ^ z;
            z <= T;
        end
    end
    
endmodule
