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
    
    wire db_out;
    debouncer db(
        .clk(clk),
        .rst(rst),
        .in(x),
        .out(db_out)
    );
    
    wire sig_out;
    synchronizer sync(
        .clk(clk),
        .sig(db_out),
        .sig1(sig_out)
    );
    
    risingEdgeDetector red(
        .clk(clk),
        .rst(rst),
        .x(sig_out),
        .z(z)
    );
    
endmodule
