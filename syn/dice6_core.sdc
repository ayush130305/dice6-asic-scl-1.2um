# dice6_core.sdc - Timing constraints for dice6_core (the placed-and-routed block)
# clk 10 MHz; rst_n and roll are asynchronous inputs; 10 ns output budget, 1.0 pF loads.
# Units: ns, pF. Read by OpenSTA / OpenROAD (read_sdc).

# ---- Clock ----------------------------------------------------------------------------------------
create_clock -name CLK -period 100 [get_ports clk]      ;# 10 MHz

# ---- Inputs: both asynchronous, nothing to time ---------------------------------------------------
set_false_path -from [get_ports rst_n]                  ;# Asynchronous reset (DFCL11 / DFPR11 clear and preset)
set_false_path -from [get_ports roll]                   ;# Button, goes through btn_sync's 2-flop synchroniser

# ---- Outputs (10 ns before the capturing edge, 1 pF each = OPAD04 input) ------------------------
set_output_delay 10 -clock CLK [get_ports {led_pn* face_pn* rolling_pn}]
set_load 1.0 [all_outputs]
