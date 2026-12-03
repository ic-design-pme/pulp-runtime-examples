onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/tck_i
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/trst_ni
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/tms_i
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/td_i
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/td_o
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/sys_clk_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/periph_clk_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/rstn_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/rx_char_event_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/err_event_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_data_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_addr_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_valid_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rwn_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_ready_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_data_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_startaddr_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_size_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_datasize_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_continuous_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_en_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_clr_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_en_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_pending_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_curr_addr_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rx_bytes_left_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_startaddr_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_size_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_datasize_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_continuous_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_en_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_clr_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_en_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_pending_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_curr_addr_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_tx_bytes_left_i}
add wave -noupdate -color Coral {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_tx_req_o}
add wave -noupdate -color Coral {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_tx_gnt_i}
add wave -noupdate -color Coral {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_tx_datasize_o}
add wave -noupdate -color Coral -radix ascii {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_tx_i}
add wave -noupdate -color Coral {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_tx_valid_i}
add wave -noupdate -color Coral {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_tx_ready_o}
add wave -noupdate -color Gray90 {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/uart_tx_o}
add wave -noupdate -color Gray90 {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/uart_rx_i}
add wave -noupdate -color Gold {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_rx_datasize_o}
add wave -noupdate -color Gold -radix ascii {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_rx_o}
add wave -noupdate -color Gold {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_rx_valid_o}
add wave -noupdate -color Gold {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/data_rx_ready_i}
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {10397227954 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 197
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 2
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {10395711674 ps} {10401659017 ps}
