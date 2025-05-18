`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/18/2025 07:51:53 PM
// Design Name: 
// Module Name: DoubleDabble_TB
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


module DoubleDabble_TB();

    reg [15:0] Product;
    wire [3:0] BCD0, BCD1, BCD2, BCD3, BCD4;
    
    DoubleDabble db (
        .Product(Product),
        .BCD0(BCD0),
        .BCD1(BCD1),
        .BCD2(BCD2),
        .BCD3(BCD3),
        .BCD4(BCD4)
    );
    
    initial begin
        Product = 16'b0;
        #10
        
        Product = 16'd1;
        #200;
        
        Product = 16'd15;
        #200;
        
        // TODO: negative values
        $finish;
    end

endmodule
