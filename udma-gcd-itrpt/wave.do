onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/tck_i
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/trst_ni
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/tms_i
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/td_i
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/jtag_tap_top_i/td_o
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/clk
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/rst_n
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/start
add wave -noupdate -radix unsigned /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/a
add wave -noupdate -radix unsigned /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/b
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/ready
add wave -noupdate -radix unsigned /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/r
add wave -noupdate /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/i_udma/i_gcd/gcd_core_0/done
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/u_evnt_gen/s_fc_mask
add wave -noupdate -color Gold /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/s_events
add wave -noupdate -color Gold {/tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/s_events[34]}
add wave -noupdate -color Orange /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/u_evnt_gen/fc_event_ready_i
add wave -noupdate -color Orange -radix decimal /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/u_evnt_gen/fc_event_data_o
add wave -noupdate -color Orange /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/soc_peripherals_i/u_evnt_gen/fc_event_valid_o
add wave -noupdate -color Orange -radix unsigned /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/fc_subsystem_i/fc_eu_i/r_fifo_event
add wave -noupdate -color Plum -radix unsigned /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/fc_subsystem_i/fc_eu_i/core_irq_id_o
add wave -noupdate -color Plum /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/fc_subsystem_i/fc_eu_i/core_irq_req_o
add wave -noupdate -color Plum /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/fc_subsystem_i/fc_eu_i/core_irq_ack_i
add wave -noupdate -color Plum /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/fc_subsystem_i/fc_eu_i/core_irq_sec_o
add wave -noupdate -color Plum -radix unsigned /tb_pulp/i_dut/soc_domain_i/pulp_soc_i/fc_subsystem_i/fc_eu_i/core_irq_id_i
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {10273570817 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 205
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
WaveRestoreZoom {10273130725 ps} {10274973214 ps}
