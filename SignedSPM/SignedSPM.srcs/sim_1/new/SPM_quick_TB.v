`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/19/2025 12:24:08 AM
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


module SPM_quick_TB();

    reg clk, rst, start;
    reg [7:0] A, B;
    wire [15:0] Product;
    wire done;

    SPM_quick spm (
        .clk(clk),
        .rst(rst),
        .start(start),
        .A(A),
        .B(B),
        .Product(Product),
        .done(done)
    );
    
    always #5 clk = ~clk;
    
    initial begin
        clk = 0;
        rst = 1;
        A = 0;
        B = 0;
        start = 0;
        #20
        
        rst = 0;
        #20

        A = 8'd5;
        B = -8'd3;
        start = 1;
        #10
        start = 0;

        // TODO: another test cases
    end

endmodule
