# Cross-Architecture FPGA Template

Template for FPGA projects that target multiple architectures. Designs are developed on a **Basys 3** (Xilinx Artix-7 XC7A35TCPG236-1) and ported to an **iCE40 HX4K** board.

## Directory Structure

- `rtl/` — Portable Verilog source files. This is where all design work goes. No vendor-specific code allowed here.
- `tb/` — Testbenches. Also portable, no vendor dependencies.
- `constraints/` — Pin mapping files, one per target board. These are vendor-specific by nature.
  - `basys3.xdc` — Xilinx format, for Vivado
  - `ice40.pcf` — iCE40 format, for nextpnr
- `vivado/` — Xilinx Vivado project files (.xpr, .runs, etc). Proprietary, not portable. Gitignored.
- `ice40/` — iCE40 build directory with a Makefile for the open-source toolchain (yosys + nextpnr + icepack).

## Key Principle

RTL and testbenches are kept strictly separate from vendor tooling. Everything in `rtl/` and `tb/` must be standard Verilog with no vendor IP or primitives. This ensures designs can move between Xilinx and iCE40 (or any other target) by only changing constraints and build configuration.

## Building

### Basys 3 (Vivado)
1. Open Vivado, create a project in `vivado/` targeting xc7a35tcpg236-1
2. Add sources from `rtl/` and constraints from `constraints/basys3.xdc`
3. Run Synthesis → Implementation → Generate Bitstream → Program Device

### iCE40 (Open-source toolchain)
```
cd ice40
make        # synth + place/route + bitstream
make prog   # program the board
make sim    # simulate with Icarus Verilog
```

## Simulation

Testbenches can be run with Icarus Verilog from anywhere:
```
iverilog -o sim.vvp rtl/top.v tb/top_tb.v
vvp sim.vvp
gtkwave top_tb.vcd
```

## Starting a New Project

Copy this template directory, rename it, and replace `top.v` with your design. Update the constraints files for whichever pins you use.
