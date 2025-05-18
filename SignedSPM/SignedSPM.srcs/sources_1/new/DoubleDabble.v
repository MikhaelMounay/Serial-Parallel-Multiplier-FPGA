`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 02:31:19 PM
// Design Name: 
// Module Name: DoubleDabble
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


module DoubleDabble(
    input [15:0] Product,
    output [3:0] BCD0, BCD1, BCD2, BCD3, BCD4
    );
    
    reg [15:0] Product_reg;
    reg [19:0] BCDall;
    
    integer i;
    always @(Product) begin
        Product_reg = Product[15] ? (~Product + 1) : Product;
        BCDall = 0;
        
        for (i = 0; i < 16; i = i+1) begin
            if (BCDall[3:0] >= 5) BCDall[3:0] = BCDall[3:0] + 3;
            if (BCDall[7:4] >= 5) BCDall[7:4] = BCDall[7:4] + 3;
            if (BCDall[11:8] >= 5) BCDall[11:8] = BCDall[11:8] + 3;
            if (BCDall[15:12] >= 5) BCDall[15:12] = BCDall[15:12] + 3;
            if (BCDall[19:16] >= 5) BCDall[19:16] = BCDall[19:16] + 3;
            
            BCDall = {BCDall[18:0], Product_reg[15 - i]};
        end
        
    end
    
    assign BCD0 = BCDall[3:0];
    assign BCD1 = BCDall[7:4];
    assign BCD2 = BCDall[11:8];
    assign BCD3 = BCDall[15:12];
    assign BCD4 = BCDall[19:16];
    
endmodule
