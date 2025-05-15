`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 02:49:58 PM
// Design Name: 
// Module Name: PushBtnDetector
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


module PushBtnDetector(
    input clk, rst, x,
    output z
    );
    
    wire clk_out;
    clockDivider #(250000) clkdiv(.clk(clk), .rst(rst), .clk_out(clk_out));
    
    wire db_out;
    debouncer db(
        .clk(clk_out),
        .rst(rst),
        .in(x),
        .out(db_out)
    );
    
    wire sig_out;
    synchronizer sync(
        .clk(clk_out),
        .sig(db_out),
        .sig1(sig_out)
    );
    
    risingEdgeDetector red(
        .clk(clk_out),
        .rst(rst),
        .x(sig_out),
        .z(z)
    );
    
endmodule
