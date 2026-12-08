onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/tck_i
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/trst_ni
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/tms_i
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/td_i
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/td_o
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/N_PERIPHS
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/PER_ID_GCD
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/s_clk_periphs_core
add wave -noupdate -expand /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/s_periph_valid
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/sys_clk_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/periph_clk_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/rstn_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/uart_rx_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/uart_tx_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/rx_char_event_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/err_event_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_data_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_addr_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_valid_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_rwn_i}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_ready_o}
add wave -noupdate {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_uart_gen[0]/i_uart/cfg_data_o}
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/sys_clk_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/periph_clk_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/rstn_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/cfg_data_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/cfg_addr_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/cfg_valid_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/cfg_rwn_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/cfg_ready_o
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/cfg_data_o
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/rstn_i
add wave -noupdate -color Gold -radix decimal /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/cfg_data_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/cfg_addr_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/cfg_valid_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/cfg_rwn_i
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/cfg_data_o
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/cfg_ready_o
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/r_gcd_data_a
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/r_gcd_data_b
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/r_gcd_data_r
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/s_wr_addr
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/u_reg_if/s_rd_addr
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/clk
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/rst_n
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/start
add wave -noupdate -radix decimal /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/a
add wave -noupdate -radix decimal /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/b
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/ready
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/done
add wave -noupdate -radix decimal /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/r
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/state_reg
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {10007374362 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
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
WaveRestoreZoom {9968389607 ps} {10030082984 ps}
