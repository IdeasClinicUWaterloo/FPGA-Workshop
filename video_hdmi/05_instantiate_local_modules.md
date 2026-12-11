# Instantiating Local Modules
In this step, you will instantiate local modules in `vga_top.sv` (DE10-Lite) or `hdmi_top.sv` (Cyclone V):
- `video_timing`
- `i2c_config` (only for the Cyclone V development board)
- `renderer`

These modules are provided because in real FPGA projects you typically reuse existing, tested implementations for standard interfaces like video timing and I2C communication.

## Instantiating Local Modules

Local modules are instantiated exactly the same way as the PLL in the previous step: write the module's name, give the copy a unique name, and connect its ports. Quartus finds every module in your project by name, so there is nothing to declare first.

> NOTE
> `video_timing` and `i2c_config` are written in **VHDL**, while `renderer` is written in SystemVerilog. Quartus lets you mix both languages in one project, and you instantiate a VHDL module from SystemVerilog the same way as a SystemVerilog module. You do not need to edit the VHDL files.

### General Syntax

```systemverilog
module_name #(
	// Parameters which can be passed to the instantiated module to change its behaviour
	// These parameters are fixed during runtime.
	.PARAM1 (constant1),
	.PARAM2 (constant2)
) instance_name (
	// Signals which are the inputs and outputs of the module.
	.port_input    (signal1),
	.port_output   (signal2),
	.port_const_in (0),
	.port_expr_in  (~signal2)
);
```

### Key notes
- The parameter list `#( ... )` can be omitted when using the module's default values. Parameters act as constants (in VHDL they are called **generics**). For this project, we don't want to overwrite any of the constants in `video_timing`, `i2c_config`, etc. so we omit the parameter list.
- A port can be connected to a constant or an expression, not just a signal, as shown by `port_const_in` and `port_expr_in` above.

## How to instantiate `video_timing`

### 1. Identify input and output signals

We need to know what are the input and output signals for `video_timing`. We can do this by navigating to `video_timing.vhd` and looking at its **entity declaration**, which is how VHDL outlines a module's inputs and outputs.

The **entity declaration** in `video_timing` looks like this:

**[INSERT SCREENSHOT: video_timing.vhd entity declaration]**

Since this file is VHDL, here is how its types match the SystemVerilog types you will use:

| VHDL | SystemVerilog |
|---|---|
| `INTEGER` | `int` |
| `STD_LOGIC` | `logic` |
| `STD_LOGIC_VECTOR(23 downto 0)` | `logic [23:0]` |

You should notice that the input signals for `video_timing` are:
- `clk`
- `reset`

Likewise, you should also note that the outputs for `video_timing` are:
- `hcount`
- `vcount`
- `hsync`
- `vsync`
- `de`
- `frame_start`

### 2. Set up input and output signals

Under the `// video timing signals` comment, we need to add the outputs we identified to support our video timing generator.

We do **not** need to declare new signals for the `clk` and `reset` inputs. These will be connected later when instantiating the module. The clock and reset wiring will be explained in that step.

You can copy and paste this into the module body:
````systemverilog
// video timing signals
int   hcount;                          // current horizontal pixel position
int   vcount;                          // current vertical pixel position
logic hsync, vsync, de, frame_start;
````

### 3. Write instantiation

Under the `// video timing instantiation` comment, copy and paste this instantiation:

````systemverilog
// video timing instantiation
video_timing video_timing_inst (
	.clk         (clk_pixel),
	.reset       (~pll_locked | reset),
	.hcount      (hcount),
	.vcount      (vcount),
	.hsync       (hsync),
	.vsync       (vsync),
	.de          (de),
	.frame_start (frame_start)
);
````

### Helpful notes
We use the PLL output `clk_pixel` as the clock input. The reset input is driven by `~pll_locked | reset`, ensuring the module resets when the PLL is not locked or when the reset button is pressed. 

The same clock and reset is used for the other local modules in the project, such as `i2c_config` and `game_logic`.

## Your Turn

### 1. Instantiate `i2c_config` in `hdmi_top.sv` (Cyclone V only)

> NOTE
> **DE10-Lite:** skip this part. The DE10-Lite outputs VGA directly, so there is no HDMI transmitter chip to configure over I2C.

Use the same steps that we went through for `video_timing` to instantiate `i2c_config`.

You should also know that we do **not** need to add new signals for the outputs of this module. Instead, we will connect the outputs of `i2c_config` straight to the top-level ports: `I2C_SCL` and `I2C_SDA`.

This can be copied and pasted into the module body:
````systemverilog
// i2c instantiation
i2c_config i2c_config_inst (
	// FILL IN the other two missing signals here

	// Mapping the outputs: scl and sda to the top-level ports: I2C_SCL and I2C_SDA
	.scl (I2C_SCL),
	.sda (I2C_SDA)
);
````

Here is the block diagram for `i2c_config` to help you:

**[INSERT SCREENSHOT: i2c_config block diagram]**

#### Reminder: Clock and Reset Wiring
- **All the local modules** in this project that need a clock use `clk_pixel` (the output of the PLL) as their `clk` input.
- **All local modules** in this project that need a reset use `~pll_locked | reset` as their `reset` input.

If you want to learn more about I2C communication, please see [Appendix A](../appendices/appendix_a.md).

### 2. Instantiate `renderer`

Use the same steps that we went through for `video_timing` to instantiate `renderer` (except `clk` and `reset`, which `renderer` does not have). Its ports are listed at the top of `renderer.sv`.

As you do this, here are some things to keep in mind:

- Remember to create the output signal for `rgb` of type `logic [23:0]` under the `// renderer signals` comment.
- Notice in the block diagram below that the signals for the inputs of `renderer` are the same signals used in the outputs for `video_timing`.

Here is the block diagram for `renderer` to help you:

**[INSERT SCREENSHOT: renderer block diagram]**

#### Ignore all game logic signals for now

We will be ignoring all the game logic signals (`pl_y`, `pr_y`, `ball_x`, `ball_y`, `score_l`, and `score_r`) for `renderer` because right now we're just trying to get the display working. They are commented out in `renderer.sv` until a later step.

### 3. Compile and Verify
Now, compile the project and resolve any errors. The board will not display anything on the monitor yet.

However, you can use the RTL Viewer and compare your design to the screenshot below to verify your implementation.

**DE10-Lite:**

**[INSERT SCREENSHOT: RTL Viewer of vga_top with pll_74mhz, video_timing and renderer connected]**

**Cyclone V:**

**[INSERT SCREENSHOT: RTL Viewer of hdmi_top with pll_74mhz, video_timing, i2c_config and renderer connected]**

---

|Back: [Instantiating Modules](04_instatiate_pll.md) | [Top](../README.md) |Next: [Connecting the FPGA to a Monitor](06_display_over_hdmi.md)|
|---|---|---|