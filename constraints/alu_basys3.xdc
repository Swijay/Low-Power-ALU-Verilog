## FPGA Constraint File Example
## Board: Basys 3
## Note: Modify pin numbers according to your FPGA board.

## Operand A switches
set_property PACKAGE_PIN V17 [get_ports {A[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {A[0]}]

set_property PACKAGE_PIN V16 [get_ports {A[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {A[1]}]

set_property PACKAGE_PIN W16 [get_ports {A[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {A[2]}]

set_property PACKAGE_PIN W17 [get_ports {A[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {A[3]}]

## Operand B switches
set_property PACKAGE_PIN W15 [get_ports {B[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[0]}]

set_property PACKAGE_PIN V15 [get_ports {B[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[1]}]

set_property PACKAGE_PIN W14 [get_ports {B[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[2]}]

set_property PACKAGE_PIN W13 [get_ports {B[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {B[3]}]

## Opcode switches
set_property PACKAGE_PIN R2 [get_ports {opcode[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {opcode[0]}]

set_property PACKAGE_PIN T1 [get_ports {opcode[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {opcode[1]}]

set_property PACKAGE_PIN U1 [get_ports {opcode[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {opcode[2]}]

set_property PACKAGE_PIN W2 [get_ports {opcode[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {opcode[3]}]

## Enable switch
set_property PACKAGE_PIN T2 [get_ports enable]
set_property IOSTANDARD LVCMOS33 [get_ports enable]

## Low power mode switch
set_property PACKAGE_PIN R3 [get_ports low_power_mode]
set_property IOSTANDARD LVCMOS33 [get_ports low_power_mode]

## Result LEDs
set_property PACKAGE_PIN U16 [get_ports {result[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {result[0]}]

set_property PACKAGE_PIN E19 [get_ports {result[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {result[1]}]

set_property PACKAGE_PIN U19 [get_ports {result[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {result[2]}]

set_property PACKAGE_PIN V19 [get_ports {result[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {result[3]}]

## Flags
set_property PACKAGE_PIN W18 [get_ports zero_flag]
set_property IOSTANDARD LVCMOS33 [get_ports zero_flag]

set_property PACKAGE_PIN U15 [get_ports carry_flag]
set_property IOSTANDARD LVCMOS33 [get_ports carry_flag]

set_property PACKAGE_PIN U14 [get_ports overflow_flag]
set_property IOSTANDARD LVCMOS33 [get_ports overflow_flag]

set_property PACKAGE_PIN V14 [get_ports negative_flag]
set_property IOSTANDARD LVCMOS33 [get_ports negative_flag]