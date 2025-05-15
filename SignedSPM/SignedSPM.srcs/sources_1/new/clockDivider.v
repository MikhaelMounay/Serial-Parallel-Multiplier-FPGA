`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 02:53:26 PM
// Design Name: 
// Module Name: clockDivider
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


// f_in / f_out = 2n
// n = f_in / 2 f_out


module clockDivider #(parameter n = 50000000) (
    input clk, rst,
    output reg clk_out
    );
    
    wire [31:0] count;
    counterModN #(32,n) counterMod(.clk(clk), .reset(rst), .count(count), .en(1'b1));
    
    always @ (posedge clk, posedge rst) begin
        if (rst)
            clk_out <= 0;
        else if (count == n-1)
            clk_out <= ~clk_out;
    end
endmodule
