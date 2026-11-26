# Input Clocks

create_clock 				-name {ARCH_REF_12M288} \
								-period 81.380ns \
								-waveform { 0.000 0.500 } \
								[get_ports {ARCH_MCLK_PIN}]
								
create_clock 				-name {ARCH_FSYNC_48K} \
								-period 20833.33ns \
								-waveform { 0.000 0.500 } \
								[get_ports {ARCH_FSYNC_PIN}]
#############################################################################################################

# PLL Clocks

#PLLA OUTPUT 12M288 TO 98M304 pllout_98M304
create_generated_clock 	[get_pins {inst20|altpll_component|auto_generated|pll1|clk[0]}] \
								-name {PLLOUT_98M304} \
								-source [get_pins {inst20|altpll_component|auto_generated|pll1|inclk[0]}] \
								-multiply_by 8 \
								-duty_cycle 50 \
								-phase 180 \
								-master_clock [get_clocks {ARCH_REF_12M288}]		

#PLLA OUTPUT 12M288 TO 3M072 ARCH_SCLK								
create_generated_clock  -name {ARCH_SCLK_3M072} \
								-source [get_pins {inst20|altpll_component|auto_generated|pll1|inclk[0]}] \
								-duty_cycle 50.000 \
								-divide_by 4 \
								-phase 180 \
								-master_clock [get_clocks {ARCH_REF_12M288}] \
								[get_pins {inst20|altpll_component|auto_generated|pll1|clk[1]}] 

#PLLA OUTPUT 12M288 TO 48K FSYNC ARCH_LRCLK								
create_generated_clock  -name {ARCH_LRCLK_48K} \
								-source [get_pins {inst20|altpll_component|auto_generated|pll1|inclk[0]}] \
								-duty_cycle 50.000 \
								-divide_by 256 \
								-phase 180 \
								-master_clock [get_clocks {ARCH_REF_12M288}] \
								[get_pins {inst20|altpll_component|auto_generated|pll1|clk[2]}] 

#PLLA OUTPUT 12M288 TO 12M288 ARCH_MCLK_N								
create_generated_clock  -name {ARCH_MCLK_N_12M288} \
								-source [get_pins {inst20|altpll_component|auto_generated|pll1|inclk[0]}] \
								-duty_cycle 50.000 \
								-phase 180 \
								-master_clock [get_clocks {ARCH_REF_12M288}] \
								[get_pins {inst20|altpll_component|auto_generated|pll1|clk[3]}] 
#############################################################################################################
								
# CLOCK DIVIDERS

#90M304 to 49M152
create_generated_clock 	[get_nets {inst13|clk_div2}] \
								-name {PLLOUT_49M152} \
								-source [get_pins {inst20|altpll_component|auto_generated|pll1|clk[0]}] \
								-divide_by 2 \
								-duty_cycle 50 \
								-master_clock [get_clocks {PLLOUT_98M304}]
									
#49M152 to 24M576								
create_generated_clock 	[get_nets {inst7|clk_div2}] \
								-name {PLLOUT_24M576} \
								-source [get_nets {inst13|clk_div2}] \
								-divide_by 2 \
								-duty_cycle 50 \
								-master_clock [get_clocks {PLLOUT_49M152}]
						
#24M576 to 12M288						
create_generated_clock 	[get_nets {inst8|clk_div2}] \
								-name {PLLOUT_12M288} \
								-source [get_nets {inst7|clk_div2}] \
								-divide_by 2 \
								-duty_cycle 50 \
								-master_clock [get_clocks {PLLOUT_24M576}]
#############################################################################################################

# AES RX and SRC

#98M304 to 3M072 I2S_SCLK
create_generated_clock	[get_registers {inst10|src_core|i2s_tx|i2s_sclk}] \
								-name {I2S_SCLK} \
								-source [get_pins {inst20|altpll_component|auto_generated|pll1|clk[0]}] \
								-divide_by 32 \
								-duty_cycle 50 \
								-master_clock [get_clocks {PLLOUT_98M304}]
									
#98M304 to 48K I2S_LRCLK
create_generated_clock	[get_registers {inst10|src_core|i2s_tx|i2s_ws}] \
								-name {I2S_LRCLK} \
								-source [get_pins {inst20|altpll_component|auto_generated|pll1|clk[0]}] \
								-divide_by 2048 \
								-duty_cycle 50 \
								-master_clock [get_clocks {PLLOUT_98M304}]

