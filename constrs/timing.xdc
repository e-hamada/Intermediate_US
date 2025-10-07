set_false_path -through [get_ports {LED[1]}]
set_false_path -through [get_ports {LED[2]}]
set_false_path -through [get_ports {LED[3]}]
set_false_path -through [get_ports {LED[4]}]

##SiTCP################

set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */GMII_RXBUF/cmpWrAddr_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXBUF/smpWrStatusAddr_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */GMII_TXBUF/orRdAct_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_TXBUF/irRdAct_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */GMII_TXBUF/muxEndTgl_reg/C}] -to [get_pins -hier -filter {name =~ */GMII_TXBUF/rsmpMuxTrnsEnd_reg*/D}] 8.500

set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX10Data_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/irMacFlowEnb_reg/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX12Data_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyMac_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX13Data_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyMac_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX14Data_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyMac_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX15Data_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyMac_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX16Data_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyMac_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX17Data_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyMac_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX18Data_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyIp_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX19Data_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyIp_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX1AData_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyIp_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */SiTCP_INT_REG/regX1BData_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_RXCNT/muxMyIp_reg*/D}] 8.500

set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */GMII_TXBUF/dlyBank0LastWrAddr_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_TXBUF/rsmpBank0LastWrAddr_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */GMII_TXBUF/dlyBank1LastWrAddr_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_TXBUF/rsmpBank1LastWrAddr_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */GMII_TXBUF/memRdReq_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_TXBUF/irMemRdReq_reg*/D}] 8.500

set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */GMII_RXCNT/orMacTim_reg*/C}] -to [get_pins -hier -filter {name =~ */GMII_TXCNT/irMacPauseTime_reg*/D}] 8.500
set_max_delay -datapath_only -from [get_pins -hier -filter {name =~ */GMII_RXCNT/orMacPause_reg/C}] -to [get_pins -hier -filter {name =~ */GMII_TXCNT/irMacPauseExe_reg[0]/D}] 8.500

set_false_path -from [get_pins -hier -filter {name =~ */SiTCP_INT/SiTCP_RESET_OUT_reg*/C}]


#######################

create_clock -period 8.000 -name MIKUMARI_SECOND_RXP -waveform {0.000 4.000} [get_ports MIKUMARI_SECOND_RXP]

#create_generated_clock -name clk_sys -source OSC [get_pins u_clk_wiz_0/inst/mmcme4_adv_inst/CLKOUT0]
#create_generated_clock -name independent_clock -source OSC  [get_pins u_clk_wiz_0/inst/mmcme4_adv_inst/CLKOUT1]

create_generated_clock -name clk_fast [get_pins u_toplevel_SECOND/u_MMCM_CDCM/inst/mmcme4_adv_inst/CLKOUT0]
create_generated_clock -name clk_slow_CLR [get_pins u_toplevel_SECOND/u_MMCM_CDCM/inst/mmcme4_adv_inst/CLKOUT3]
create_generated_clock -name clk_slow [get_pins u_toplevel_SECOND/u_MMCM_CDCM/inst/BUFGCE_DIV_CLK3_inst/O]

set_clock_groups -name async_sys_gmii -asynchronous -group [get_clocks clk_sys_clk_wiz_0] -group [get_clocks independent_clock_clk_wiz_0] -group [get_clocks clk_idelay_REFCLK_clk_wiz_0] -group [get_clocks {clk_fast clk_slow clk_slow_CLR}]
set_false_path -from [get_clocks MIKUMARI_SECOND_RXP] -to [get_clocks -of_objects [get_pins u_toplevel_SECOND/u_MMCM_CDCM/inst/mmcme4_adv_inst/CLKOUT0]]

set_property CLOCK_DELAY_GROUP group_mmcm_cdcm_second [get_nets u_toplevel_SECOND/u_MMCM_CDCM/inst/clk_fast_TX_out]
set_property CLOCK_DELAY_GROUP group_mmcm_cdcm_second [get_nets u_toplevel_SECOND/u_MMCM_CDCM/inst/clk_fast_RX_out]
set_property CLOCK_DELAY_GROUP group_mmcm_cdcm_second [get_nets u_toplevel_SECOND/u_MMCM_CDCM/inst/clk_slow]

#set_false_path -from [get_clocks -of_objects [get_pins u_clk_wiz_0/inst/mmcme4_adv_inst/CLKOUT0]] -to [get_clocks -of_objects [get_pins u_MMCM_CDCM/inst/BUFGCE_DIV_CLK4_inst/O]]
#set_false_path -from [get_clocks MIKUMARI_RXP] -to [get_clocks -of_objects [get_pins u_MMCM_CDCM/inst/mmcme4_adv_inst/CLKOUT0]]

