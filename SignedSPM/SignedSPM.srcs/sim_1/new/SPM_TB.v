`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/21/2025 04:49:11 AM
// Design Name: 
// Module Name: SPM_TB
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


module SPM_TB();

    reg clk, rst, start;
    reg [7:0] A, B;
    wire done;
    wire [15:0] Product;

    SPM spm(
        .clk(clk),
        .rst(rst),
        .start(start),
        .A(A),
        .B(B),
        .done(done),
        .Product(Product)
    );

    always begin
        #5 clk = ~clk;  // Toggle clock every 5 time units
    end
    
    initial begin
        clk = 0;
        rst = 1;
        start = 0;
        A = 8'b0;
        B = 8'b0;
        
        #20;
        rst = 0;
        A = 8'd2;
        B = 8'd9;
        start = 1;
        #10;
        start = 0;
        
        #200;
        rst = 0;
        A = 8'd8;
        B = -8'd2;
        start = 1;
        #10;
        start = 0;
        
        #200;
        rst = 0;
        A = -8'd10;
        B = 8'd2;
        start = 1;
        #10;
        start = 0;
        
        #200;
        rst = 0;
        A = -8'd2;
        B = -8'd3;
        start = 1;
        #10;
        start = 0;
        
    end

endmodule
