`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/21/2025 04:08:48 AM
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
    input clk, rst, start,
    input [7:0] A, B,
    output reg done,
    output reg [15:0] Product
    );
    
    reg [4:0] index;
    reg shiftRegB;
    wire p;
    
    wire [15:0] shiftB;
    assign shiftB = {{8{B[7]}},B};
    
    SPMbit spm_bit(.clk(clk), .rst(rst | start), .A(A), .B(shiftRegB), .P(p));
    
    reg en;
    
    always @(posedge clk or posedge rst) begin
        if(rst) begin
            index <= 5'b0;
            Product <= 16'd0;
            en <= 1'b0;
            done <= 1'b0;
            shiftRegB <= 1'b0;
        end else if (start) begin
            index <= 5'b0;
            
            en <= 1'b1;
            done <= 1'b0;
            
            shiftRegB <= shiftB[0];
            
            Product = 16'd0;
        end else if (en) begin
            if(index == 5'd16) begin
                done <= 1'b1;
                en <= 1'b0;
            end
            
            Product <= {p,Product[15:1]};
            
            shiftRegB <= shiftB[index + 1];
            
            index <= index + 1;
        end
    end

endmodule
