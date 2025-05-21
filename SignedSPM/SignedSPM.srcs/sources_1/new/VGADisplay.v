`timescale 1ns / 1ps

module VGADisplay (
    input clk,
    input rst,
    input [3:0] bcd0, bcd1, bcd2, bcd3, bcd4,
    input [1:0] windowStart,
    output [2:0] vgaRed,     // Modified to match 3-bit red
    output [2:0] vgaGreen,   // Modified to match 3-bit green
    output [1:0] vgaBlue,    // Modified to match 2-bit blue
    input [7:0] A, B, 
    output Hsync,
    output Vsync
);

    // === 1. Generate 25 MHz Pixel Clock ===
    reg [1:0] clk_div = 0;
    wire clk_25;
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            clk_div <= 0;
        else
            clk_div <= clk_div + 1;
    end
    
    assign clk_25 = clk_div[1];

    // === 2. VGA Timing Parameters for 640x480@60Hz ===
    reg [9:0] h_count = 0;
    reg [9:0] v_count = 0;

    always @(posedge clk_25 or posedge rst) begin
        if (rst) begin
            h_count <= 0;
            v_count <= 0;
        end
        else if (h_count == 799) begin
            h_count <= 0;
            if (v_count == 524) 
                v_count <= 0;
            else 
                v_count <= v_count + 1;
        end else begin
            h_count <= h_count + 1;
        end
    end

    assign Hsync = ~(h_count >= 656 && h_count < 752);
    assign Vsync = ~(v_count >= 490 && v_count < 492);

    wire visible = (h_count < 640 && v_count < 480);

    wire [3:0] digit0, digit1, digit2,digit3,digit4, digit5;

    // === 3. Select digits based on windowStart ===
    assign digit0 = bcd0;

    assign digit1 = bcd1;
    assign digit2 = bcd2;
    assign digit3 = bcd3;
    assign digit4=bcd4;
    assign digit5 = (A[7] ^ B[7]) ? 4'd80 : 4'd84;  // If A[0] ^ B[0] == 1, use minus sign, else use plus sign
    // === 4. Font ROM for digits 0-9 (unpacked properly) ===
    reg [7:0] font [0:79]; // 10 digits × 8 rows
reg [7:0] negative_sign [0:2]; 
    initial begin
        // digit 0
        font[0]  = 8'b00111100; font[1]  = 8'b01100110;
        font[2]  = 8'b01101110; font[3]  = 8'b01110110;
        font[4]  = 8'b01100110; font[5]  = 8'b01100110;
        font[6]  = 8'b00111100; font[7]  = 8'b00000000;
        // digit 1
        font[8]  = 8'b00011000; font[9]  = 8'b00111000;
        font[10] = 8'b00011000; font[11] = 8'b00011000;
        font[12] = 8'b00011000; font[13] = 8'b00011000;
        font[14] = 8'b01111110; font[15] = 8'b00000000;
        // digit 2
        font[16] = 8'b00111100; font[17] = 8'b01100110;
        font[18] = 8'b00000110; font[19] = 8'b00001100;
        font[20] = 8'b00110000; font[21] = 8'b01100000;
        font[22] = 8'b01111110; font[23] = 8'b00000000;
        // digit 3
        font[24] = 8'b00111100; font[25] = 8'b01100110;
        font[26] = 8'b00000110; font[27] = 8'b00011100;
        font[28] = 8'b00000110; font[29] = 8'b01100110;
        font[30] = 8'b00111100; font[31] = 8'b00000000;
        // digit 4
        font[32] = 8'b00001100; font[33] = 8'b00011100;
        font[34] = 8'b00111100; font[35] = 8'b01101100;
        font[36] = 8'b01111110; font[37] = 8'b00001100;
        font[38] = 8'b00001100; font[39] = 8'b00000000;
        // digit 5
        font[40] = 8'b01111110; font[41] = 8'b01100000;
        font[42] = 8'b01111100; font[43] = 8'b00000110;
        font[44] = 8'b00000110; font[45] = 8'b01100110;
        font[46] = 8'b00111100; font[47] = 8'b00000000;
        // digit 6
        font[48] = 8'b00111100; font[49] = 8'b01100110;
        font[50] = 8'b01100000; font[51] = 8'b01111100;
        font[52] = 8'b01100110; font[53] = 8'b01100110;
        font[54] = 8'b00111100; font[55] = 8'b00000000;
        // digit 7
        font[56] = 8'b01111110; font[57] = 8'b01100110;
        font[58] = 8'b00000110; font[59] = 8'b00001100;
        font[60] = 8'b00011000; font[61] = 8'b00011000;
        font[62] = 8'b00011000; font[63] = 8'b00000000;
        // digit 8
        font[64] = 8'b00111100; font[65] = 8'b01100110;
        font[66] = 8'b01100110; font[67] = 8'b00111100;
        font[68] = 8'b01100110; font[69] = 8'b01100110;
        font[70] = 8'b00111100; font[71] = 8'b00000000;
        // digit 9
        font[72] = 8'b00111100; font[73] = 8'b01100110;
        font[74] = 8'b01100110; font[75] = 8'b00111110;
        font[76] = 8'b00000110; font[77] = 8'b01100110;
        font[78] = 8'b00111100; font[79] = 8'b00000000;
        
        negative_sign[0] = 8'b11111111;
        negative_sign[1] = 8'b11111111;
        negative_sign[2] = 8'b11111111;
    end

    // === 5. Pixel generation ===
    reg pixel_on;
    always @(*) begin
        pixel_on = 1'b0;
        if (visible && v_count >= 100 && v_count < 164) begin  // Made digits taller
            
            if (A[7] ^ B[7]) begin
                if (v_count >= 120 && v_count < 123) begin // Height = 3 pixels
                    if (h_count >= 10 && h_count < 50) begin // Width = 8 pixels
                        pixel_on = negative_sign[v_count - 120][7 - (h_count - 10)];
                    end
                end
            end
            
            if (h_count >= 100 && h_count < 164)  // Made digits wider
                pixel_on = font[digit0 * 8 + ((v_count - 100) >> 3)][7 - ((h_count - 100) >> 3)];
            // digit 1 at x=180-244
            else if (h_count >= 180 && h_count < 244)
                pixel_on = font[digit1 * 8 + ((v_count - 100) >> 3)][7 - ((h_count - 180) >> 3)];
            // digit 2 at x=260-324
            else if (h_count >= 260 && h_count < 324)
                pixel_on = font[digit2 * 8 + ((v_count - 100) >> 3)][7 - ((h_count - 260) >> 3)];
            else if (h_count >= 340 && h_count < 404)
                pixel_on = font[digit3 * 8 + ((v_count - 100) >> 3)][7 - ((h_count - 340) >> 3)];
            else if (h_count >= 420 && h_count < 484)
                pixel_on = font[digit4 * 8 + ((v_count - 100) >> 3)][7 - ((h_count - 420) >> 3)];
        end
    end

    // Inputs Display
    wire [3:0] BCDA[0:4];
    DoubleDabble ddA(.Product({{8{A[7]}}, A}), .BCD0(BCDA[0]), .BCD1(BCDA[1]), .BCD2(BCDA[2]), .BCD3(BCDA[3]), .BCD4(BCDA[4]));
    
    wire [3:0] BCDB[0:4];
    DoubleDabble ddB(.Product({{8{B[7]}}, B}), .BCD0(BCDB[0]), .BCD1(BCDB[1]), .BCD2(BCDB[2]), .BCD3(BCDB[3]), .BCD4(BCDB[4]));
    
    // === 6. Pixel generation A ===
    reg pixel_on_A;
    always @(*) begin
        pixel_on_A = 1'b0;
        if (visible && v_count >= 180 && v_count < 244) begin  // Made digits taller
            
            if (A[7]) begin
                if (v_count >= 200 && v_count < 203) begin // Height = 3 pixels
                    if (h_count >= 10 && h_count < 50) begin // Width = 8 pixels
                        pixel_on_A = negative_sign[v_count - 180][7 - (h_count - 10)];
                    end
                end
            end
            
            if (h_count >= 100 && h_count < 164)  // Made digits wider
                pixel_on_A = font[BCDA[2] * 8 + ((v_count - 180) >> 3)][7 - ((h_count - 100) >> 3)];
            else if (h_count >= 180 && h_count < 244)
                pixel_on_A = font[BCDA[1] * 8 + ((v_count - 180) >> 3)][7 - ((h_count - 180) >> 3)];
            else if (h_count >= 260 && h_count < 324)
                pixel_on_A = font[BCDA[0] * 8 + ((v_count - 180) >> 3)][7 - ((h_count - 260) >> 3)];
        end
    end
    
    // === 7. Pixel generation B ===
    reg pixel_on_B;
    always @(*) begin
        pixel_on_B = 1'b0;
        if (visible && v_count >= 260 && v_count < 324) begin  // Made digits taller
            
            if (B[7]) begin
                if (v_count >= 280 && v_count < 283) begin // Height = 3 pixels
                    if (h_count >= 10 && h_count < 50) begin // Width = 8 pixels
                        pixel_on_B = negative_sign[v_count - 200][7 - (h_count - 10)];
                    end
                end
            end
            
            if (h_count >= 100 && h_count < 164)  // Made digits wider
                pixel_on_B = font[BCDB[2] * 8 + ((v_count - 260) >> 3)][7 - ((h_count - 100) >> 3)];
            else if (h_count >= 180 && h_count < 244)
                pixel_on_B = font[BCDB[1] * 8 + ((v_count - 260) >> 3)][7 - ((h_count - 180) >> 3)];
            else if (h_count >= 260 && h_count < 324)
                pixel_on_B = font[BCDB[0] * 8 + ((v_count - 260) >> 3)][7 - ((h_count - 260) >> 3)];
        end
    end
    
    // === 8. VGA Output (3R-3G-2B) ===
    assign vgaRed   = (pixel_on | pixel_on_A | pixel_on_B) ? 3'b111 : 3'b000;   
    assign vgaGreen = (pixel_on | pixel_on_A | pixel_on_B) ? 3'b111 : 3'b000;    
    assign vgaBlue  = (pixel_on | pixel_on_A | pixel_on_B) ? 2'b11 : 2'b00;
    
endmodule