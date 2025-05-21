`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/21/2025 04:34:08 AM
// Design Name: 
// Module Name: SPMbit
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


module SPMbit(
    input clk, rst,
    input [7:0] A,
    input B,
    output P
    );
    
    wire[7:0] S;
    
    TCMP tcmp(.clk(clk), .rst(rst), .A(A[7] & B), .S(S[7]));
    
    genvar i;
    generate
        for(i = 0; i < 7; i = i+1) begin: addbit
            CSA csa(.clk(clk), .rst(rst), .A(A[i] & B), .B(S[i+1]), .S(S[i]));
        end
    endgenerate
    
    assign P = S[0];
    
endmodule
