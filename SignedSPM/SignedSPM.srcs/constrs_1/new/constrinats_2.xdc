# Clock signal (assuming 100MHz system clock)
set_property PACKAGE_PIN W5 [get_ports sys_clk]							
set_property IOSTANDARD LVCMOS33 [get_ports sys_clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports sys_clk]

# Reset signal
set_property PACKAGE_PIN T18 [get_ports sys_rst]						
set_property IOSTANDARD LVCMOS33 [get_ports sys_rst]

# Input Buttons
set_property PACKAGE_PIN U18 [get_ports start_btn]						
set_property IOSTANDARD LVCMOS33 [get_ports start_btn]
set_property PACKAGE_PIN W19 [get_ports scroll_left_btn]						
set_property IOSTANDARD LVCMOS33 [get_ports scroll_left_btn]
set_property PACKAGE_PIN T17 [get_ports scroll_right_btn]						
set_property IOSTANDARD LVCMOS33 [get_ports scroll_right_btn]

# Output: Done Signal & windowStart
set_property PACKAGE_PIN L1 [get_ports done]
set_property IOSTANDARD LVCMOS33 [get_ports done]

set_property PACKAGE_PIN E19 [get_ports window_start[1]]
set_property IOSTANDARD LVCMOS33 [get_ports window_start[1]]

set_property PACKAGE_PIN U16 [get_ports window_start[0]]
set_property IOSTANDARD LVCMOS33 [get_ports window_start[0]]

# Input Switches for operands A and B
# Input A[7:0]
set_property PACKAGE_PIN V17 [get_ports {input_A[0]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_A[0]}]
set_property PACKAGE_PIN V16 [get_ports {input_A[1]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_A[1]}]
set_property PACKAGE_PIN W16 [get_ports {input_A[2]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_A[2]}]
set_property PACKAGE_PIN W17 [get_ports {input_A[3]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_A[3]}]
set_property PACKAGE_PIN W15 [get_ports {input_A[4]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_A[4]}]
set_property PACKAGE_PIN V15 [get_ports {input_A[5]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_A[5]}]
set_property PACKAGE_PIN W14 [get_ports {input_A[6]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_A[6]}]
set_property PACKAGE_PIN W13 [get_ports {input_A[7]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_A[7]}]

# Input B[7:0]
set_property PACKAGE_PIN V2 [get_ports {input_B[0]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_B[0]}]
set_property PACKAGE_PIN T3 [get_ports {input_B[1]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_B[1]}]
set_property PACKAGE_PIN T2 [get_ports {input_B[2]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_B[2]}]
set_property PACKAGE_PIN R3 [get_ports {input_B[3]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_B[3]}]
set_property PACKAGE_PIN W2 [get_ports {input_B[4]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_B[4]}]
set_property PACKAGE_PIN U1 [get_ports {input_B[5]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_B[5]}]
set_property PACKAGE_PIN T1 [get_ports {input_B[6]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_B[6]}]
set_property PACKAGE_PIN R2 [get_ports {input_B[7]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {input_B[7]}]

# 7-segment display
set_property PACKAGE_PIN W7 [get_ports {seg[0]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {seg[0]}]
set_property PACKAGE_PIN W6 [get_ports {seg[1]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {seg[1]}]
set_property PACKAGE_PIN U8 [get_ports {seg[2]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {seg[2]}]
set_property PACKAGE_PIN V8 [get_ports {seg[3]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {seg[3]}]
set_property PACKAGE_PIN U5 [get_ports {seg[4]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {seg[4]}]
set_property PACKAGE_PIN V5 [get_ports {seg[5]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {seg[5]}]
set_property PACKAGE_PIN U7 [get_ports {seg[6]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {seg[6]}]

# 7-segment display anode control
set_property PACKAGE_PIN U2 [get_ports {an[0]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {an[0]}]
set_property PACKAGE_PIN U4 [get_ports {an[1]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {an[1]}]
set_property PACKAGE_PIN V4 [get_ports {an[2]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {an[2]}]
set_property PACKAGE_PIN W4 [get_ports {an[3]}]					
set_property IOSTANDARD LVCMOS33 [get_ports {an[3]}]

# VGA Connector
# Red channel (3 bits)
set_property PACKAGE_PIN G19 [get_ports {vga_red[0]}]				
set_property IOSTANDARD LVCMOS33 [get_ports {vga_red[0]}]
set_property PACKAGE_PIN H19 [get_ports {vga_red[1]}]				
set_property IOSTANDARD LVCMOS33 [get_ports {vga_red[1]}]
set_property PACKAGE_PIN J19 [get_ports {vga_red[2]}]				
set_property IOSTANDARD LVCMOS33 [get_ports {vga_red[2]}]

# Green channel (3 bits)
set_property PACKAGE_PIN N19 [get_ports {vga_green[0]}]				
set_property IOSTANDARD LVCMOS33 [get_ports {vga_green[0]}]
set_property PACKAGE_PIN J17 [get_ports {vga_green[1]}]				
set_property IOSTANDARD LVCMOS33 [get_ports {vga_green[1]}]
set_property PACKAGE_PIN H17 [get_ports {vga_green[2]}]				
set_property IOSTANDARD LVCMOS33 [get_ports {vga_green[2]}]

# Blue channel (2 bits)
set_property PACKAGE_PIN G17 [get_ports {vga_blue[0]}]				
set_property IOSTANDARD LVCMOS33 [get_ports {vga_blue[0]}]
set_property PACKAGE_PIN D17 [get_ports {vga_blue[1]}]				
set_property IOSTANDARD LVCMOS33 [get_ports {vga_blue[1]}]

# Horizontal and vertical sync
set_property PACKAGE_PIN P19 [get_ports vga_hsync]						
set_property IOSTANDARD LVCMOS33 [get_ports vga_hsync]
set_property PACKAGE_PIN R19 [get_ports vga_vsync]						
set_property IOSTANDARD LVCMOS33 [get_ports vga_vsync]

# Configuration settings (do not modify)
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 3.3 [current_design]