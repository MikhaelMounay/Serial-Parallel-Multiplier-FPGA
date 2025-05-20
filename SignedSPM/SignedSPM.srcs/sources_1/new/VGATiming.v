`timescale 1ns / 1ps
module VGATiming(
    input clk,        // 25MHz clock
    input rst,
    output reg [9:0] x,  // horizontal pixel (0-799)
    output reg [9:0] y,  // vertical pixel (0-524)
    output reg Hsync,
    output reg Vsync,
    output visible     // High when within visible 640x480
);
    // VGA 640x480 @60Hz timing parameters
    localparam H_DISPLAY = 640;
    localparam H_FRONT = 16;
    localparam H_SYNC = 96;
    localparam H_BACK = 48;
    localparam H_TOTAL = H_DISPLAY + H_FRONT + H_SYNC + H_BACK;

    localparam V_DISPLAY = 480;
    localparam V_FRONT = 10;
    localparam V_SYNC = 2;
    localparam V_BACK = 33;
    localparam V_TOTAL = V_DISPLAY + V_FRONT + V_SYNC + V_BACK;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            x <= 0; y <= 0;
        end else begin
            if (x == H_TOTAL - 1) begin
                x <= 0;
                y <= (y == V_TOTAL - 1) ? 0 : y + 1;
            end else begin
                x <= x + 1;
            end
        end
    end

    always @(*) begin
        Hsync = ~(x >= H_DISPLAY + H_FRONT && x < H_DISPLAY + H_FRONT + H_SYNC);
        Vsync = ~(y >= V_DISPLAY + V_FRONT && y < V_DISPLAY + V_FRONT + V_SYNC);
    end

    assign visible = (x < H_DISPLAY && y < V_DISPLAY);
endmodule