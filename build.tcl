package require ::quartus::project
package require ::quartus::flow

project_new led_test -overwrite

set_global_assignment -name FAMILY "Cyclone IV E"
set_global_assignment -name DEVICE EP4CE10F17C8
set_global_assignment -name TOP_LEVEL_ENTITY led_test
set_global_assignment -name VERILOG_FILE led_test.v
set_global_assignment -name PROJECT_OUTPUT_DIRECTORY output_files
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
set_global_assignment -name GENERATE_RBF_FILE ON
set_global_assignment -name ON_CHIP_BITSTREAM_DECOMPRESSION OFF

# CoreEP4CE10 (F17/BGA-256) 핀 할당
set_location_assignment PIN_E16 -to clk
set_location_assignment PIN_D12 -to led[0]
set_location_assignment PIN_C11 -to led[1]
set_location_assignment PIN_B10 -to led[2]
set_location_assignment PIN_B7  -to led[3]

set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to clk
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to led[0]
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to led[1]
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to led[2]
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to led[3]

export_assignments
execute_flow -compile
project_close
