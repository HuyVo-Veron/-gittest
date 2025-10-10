onerror {resume}
quietly virtual function -install /testbench/dut/apb_interface -env /testbench/dut/apb_interface { ( ~(bool)(PRESETn ) )} dbgTemp5_102
quietly virtual function -install /testbench/dut/apb_interface -env /testbench/dut/apb_interface { (( ~(PWRITE ) ) and pre_ready )} dbgTemp6_102
quietly virtual function -install /testbench/dut/apb_interface -env /testbench/dut/apb_interface { ((bool)dbgTemp6_102  ? prdata_hold[31:0] : PRDATA[31:0])} dbgTemp6_PRDATA_3
quietly virtual function -install /testbench/dut/apb_interface -env /testbench/dut/apb_interface { ( ~(bool)(PRESETn ) )} dbgTemp7_102
quietly virtual function -install /testbench/dut/apb_interface -env /testbench/dut/apb_interface { (align_check  and ( ~(addr_error ) ))} dbgTemp29_33
quietly WaveActivateNextPane {} 0
add wave -noupdate /testbench/dut/PCLK
add wave -noupdate /testbench/dut/PRESETn
add wave -noupdate /testbench/dut/PSEL
add wave -noupdate /testbench/dut/PENABLE
add wave -noupdate /testbench/dut/PWRITE
add wave -noupdate /testbench/dut/PADDR
add wave -noupdate /testbench/dut/PWDATA
add wave -noupdate /testbench/dut/PSTRB
add wave -noupdate /testbench/dut/PSTRBCHK
add wave -noupdate /testbench/dut/PADDRCHK
add wave -noupdate /testbench/dut/PWDATACHK
add wave -noupdate /testbench/dut/PREADY
add wave -noupdate /testbench/dut/PSLVERR
add wave -noupdate /testbench/dut/PRDATA
add wave -noupdate /testbench/dut/PRDATACHK
add wave -noupdate /testbench/dut/out_reg_1/data_out_temp
add wave -noupdate /testbench/dut/IRQn_unit/IRQ_temp
add wave -noupdate /testbench/dut/IRQn_unit/IER_dataout
add wave -noupdate /testbench/dut/IRQn_unit/ISR_clear
add wave -noupdate /testbench/dut/IRQn_unit/ISR_datain
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {39394939 ps} 0} {Trace {4905000 ps} 0}
quietly wave cursor active 2
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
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
WaveRestoreZoom {4917724 ps} {5172381 ps}
