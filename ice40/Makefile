PROJ = top
RTL_DIR = ../rtl
PCF = ../constraints/ice40.pcf
DEVICE = hx4k
PACKAGE = tq144

all: $(PROJ).bin

# Synthesis (Yosys)
$(PROJ).json: $(RTL_DIR)/*.v
	yosys -p "synth_ice40 -top top -json $@" $(RTL_DIR)/*.v

# Place and Route (nextpnr)
$(PROJ).asc: $(PROJ).json $(PCF)
	nextpnr-ice40 --$(DEVICE) --package $(PACKAGE) --pcf $(PCF) --json $< --asc $@

# Bitstream
$(PROJ).bin: $(PROJ).asc
	icepack $< $@

# Program
prog: $(PROJ).bin
	iceprog $<

# Simulate (using Icarus Verilog)
sim:
	iverilog -o $(PROJ)_tb.vvp $(RTL_DIR)/*.v ../tb/$(PROJ)_tb.v
	vvp $(PROJ)_tb.vvp

clean:
	rm -f $(PROJ).json $(PROJ).asc $(PROJ).bin $(PROJ)_tb.vvp *.vcd

.PHONY: all prog sim clean
