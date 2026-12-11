# Instantiating Modules

In this step, you will add the Phase-Locked Loop (PLL) IP core to the top-level file: `vga_top.sv` or `hdmi_top.sv` (based on your development board) so that the system can generate the 74.25 MHz pixel clock required for VGA/HDMI output.

## What is a Module Instantiation?

Previously we talked about how we can use pre-built modules in SystemVerilog to create larger systems. SystemVerilog provides a mechanism called module instantiation to perform this task.

To instantiate a module, you write the module's name, give this copy a unique name, and list which signal connects to each of its ports. You do not need to declare the module first: Quartus finds it by name anywhere in your project.

### Module Instantiation Syntax

```systemverilog
module_name unique_id (
	.input_a  (signal_a),
	.input_b  (signal_b),
	.output_x (signal_x)
);
```

Each `.port_name(signal)` connects one port of the module to one signal in your design. The names before the brackets must match the port names of the module you are instantiating.

> NOTE
> SystemVerilog **is** case sensitive.
> This means that `input_a`, `iNpUt_A`, and `INPUT_A` are three different names.
> Keywords such as `module`, `logic`, and `assign` must be written in lowercase.

## How to Instantiate PLL in `vga_top.sv`/`hdmi_top.sv`

Before adding the PLL, recall the general structure of a module. 

In your `top` file, the module consists of:
- The port list (between the brackets after `module vga_top`) for the module's inputs and outputs
- The module body (between the port list and `endmodule`) for signal declarations, instantiation statements, and signal assignments

```systemverilog
module vga_top (
	// Port list: inputs and outputs go here
);
	// Module body: signal declarations, instantiations and assignments go here
endmodule
```

There is no separate declaration section for signals. signals can be declared anywhere in the module body, as long as they are declared before they are used. The skeleton has comments marking where each part goes.

### 1. Declare Internal PLL Signals

In the module body, under the `// pll_74mhz signals` comment, add internal signals to connect to the PLL.

This can be copied and pasted into the module body:
````systemverilog
// pll_74mhz signals
logic reset;       // resets input to the PLL
logic clk_pixel;   // the 74.25 MHz clock output from the PLL
logic pll_locked;  // tells you when the PLL is stable and usable
````

`logic` is SystemVerilog's type for a single wire carrying a 0 or a 1.

### 2. Drive the PLL Reset Signal

Since `reset` is an input to our PLL clock, we must drive it ourselves. Under the `// drive reset active-high` comment, drive the reset to the opposite value of `KEY[0]`, since the push-buttons on the DE10-Lite are active-low (they read 0 when pressed).

This can be copied and pasted into the module body:
````systemverilog
// drive reset active-high
assign reset = ~KEY[0];
````

`assign` continuously connects a signal to an expression, and `~` means "not".

### 3. Instantiate the PLL

Under the `// pll_74mhz instantiation` comment, copy and paste this instantiation:

````systemverilog
// pll_74mhz instantiation
pll_74mhz pll_clock (
	.inclk0 (clk_50),
	.areset (reset),
	.c0     (clk_pixel),
	.locked (pll_locked)
);
````

Instantiation tells Quartus to generate logic gates to implement the PLL, and how to connect its inputs and outputs.

In this case, we're connecting the board's 50 MHz clock to the `inclk0` port, our reset signal to the `areset` port, our pixel clock to the `c0` port, and our PLL locked signal to the `locked` port. These port names come from the ALTPLL you generated in the previous step: you can see them near the top of `pll_74mhz.v`.

### 4. Compile and Verify
Open the RTL Viewer in Quartus and inspect the generated hardware connections:

**[INSERT SCREENSHOT: RTL Viewer showing pll_74mhz with inclk0, areset, c0 and locked connected]**

If you have forgotten how to use the RTL viewer in Quartus, you can refer to the Helpful tip section in [Introductory FPGA Workshop](https://github.com/IdeasClinicUWaterloo/FPGA-Workshop/blob/d409c8767ecffe856047f44dd109682b47c48676/intro_workshop/full_adder.ipynb).

---
|Back: [Overview: Setting Up Video over VGA](03_video_hdmi_overview.md) | [Top](../README.md) |Next: [Instantiating Local Modules](05_instatiate_local_modules.md)|
|---|---|---|