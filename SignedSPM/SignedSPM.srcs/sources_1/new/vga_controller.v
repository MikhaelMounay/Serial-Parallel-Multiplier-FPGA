`timescale 1ns / 1ps

// Clock divider to generate 25MHz from 100MHz input
module clock_divider (
    input wire clk_in,
    input wire rst,
    output reg clk_out
);
    reg [1:0] count = 0;
    
    always @(posedge clk_in or posedge rst) begin
        if (rst) begin
            count <= 0;
            clk_out <= 0;
        end else begin
            count <= count + 1;
            clk_out <= (count == 2'b11); // Generate pulse when count reaches 3
        end
    end
endmodule

// Basic VGA controller for 640x480 @ 60Hz
module vga_controller (
    input wire clk25,       // 25MHz clock
    input wire rst,         // Reset signal
    output reg [2:0] red,
    output reg [2:0] green,
    output reg [1:0] blue,
    output reg hsync,
    output reg vsync
);
    // VGA 640x480@60Hz timing parameters
    parameter H_DISPLAY     = 640;  // Horizontal display area
    parameter H_FRONT_PORCH = 16;   // Front porch (right border)
    parameter H_SYNC_PULSE  = 96;   // Horizontal sync pulse width
    parameter H_BACK_PORCH  = 48;   // Back porch (left border)
    parameter H_TOTAL       = 800;  // Total horizontal pixels
    
    parameter V_DISPLAY     = 480;  // Vertical display area
    parameter V_FRONT_PORCH = 10;   // Front porch (bottom border)
    parameter V_SYNC_PULSE  = 2;    // Vertical sync pulse width
    parameter V_BACK_PORCH  = 33;   // Back porch (top border)
    parameter V_TOTAL       = 525;  // Total vertical lines

    // Counters for horizontal and vertical positions
    reg [9:0] h_count = 0;
    reg [9:0] v_count = 0;
    
    // Visible area flag
    wire display_active;
    
    // Update horizontal and vertical counters
    always @(posedge clk25 or posedge rst) begin
        if (rst) begin
            h_count <= 0;
            v_count <= 0;
        end else begin
            if (h_count == H_TOTAL - 1) begin
                h_count <= 0;
                if (v_count == V_TOTAL - 1)
                    v_count <= 0;
                else
                    v_count <= v_count + 1;
            end else
                h_count <= h_count + 1;
        end
    end
    
    // Generate sync signals
    always @(posedge clk25 or posedge rst) begin
        if (rst) begin
            hsync <= 1'b1;
            vsync <= 1'b1;
        end else begin
            // Horizontal sync - active low
            hsync <= ~((h_count >= H_DISPLAY + H_FRONT_PORCH) && 
                      (h_count < H_DISPLAY + H_FRONT_PORCH + H_SYNC_PULSE));
            
            // Vertical sync - active low
            vsync <= ~((v_count >= V_DISPLAY + V_FRONT_PORCH) && 
                      (v_count < V_DISPLAY + V_FRONT_PORCH + V_SYNC_PULSE));
        end
    end
    
    // Determine if we're in the visible area
    assign display_active = (h_count < H_DISPLAY) && (v_count < V_DISPLAY);
    
    // Generate RGB output
    always @(posedge clk25 or posedge rst) begin
        if (rst) begin
            red <= 0;
            green <= 0;
            blue <= 0;
        end else begin
            if (display_active) begin
                // Draw a white square in the middle of the screen
                if (h_count > 270 && h_count < 370 &&
                    v_count > 190 && v_count < 290) begin
                    red <= 3'b111;
                    green <= 3'b111;
                    blue <= 2'b11;  // White square
                end else begin
                    red <= 3'b000;
                    green <= 3'b000;
                    blue <= 2'b00;  // Black background
                end
            end else begin
                // Outside the visible area, output black
                red <= 3'b000;
                green <= 3'b000;
                blue <= 2'b00;
            end
        end
    end
endmodule