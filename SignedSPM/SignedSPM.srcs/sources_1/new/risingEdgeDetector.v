`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2025 02:50:54 PM
// Design Name: 
// Module Name: risingEdgeDetector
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


module risingEdgeDetector(
    input clk, rst, x,
    output z
    );
    
    reg [1:0] state, nextState;
    
    parameter [1:0] A = 2'b00, B = 2'b01, C = 2'b10;
    
    always @ (x or state) begin
        case(state)
            A:
                if (x == 0) nextState = A;
                else nextState = B;
            B:
                if (x == 0) nextState = A;
                else nextState = C;
            C:
                if (x == 0) nextState = A;
                else nextState = C;
        endcase
    end
    
    always @ (posedge clk or posedge rst) begin
        if (rst) state <= A;
        else state <= nextState;
    end
    
    assign z = (state == B);
    
endmodule
