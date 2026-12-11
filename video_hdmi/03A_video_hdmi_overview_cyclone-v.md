# Overview: Setting Up Video over HDMI

Before we can build the game logic for Pong, we first need to configure the system to display graphics over HDMI. This section provides an overview of how we will use pre-built VHDL components to show video over HDMI.

## What is Logic Reuse in SystemVerilog?

A digital system is often made up of several smaller subsystems. This allows you to design large systems using simpler and pre-designed components as building blocks. 

In SystemVerilog, modules may be reused in different portions of your logic. These modules may be instantiated, which creates a copy of them in the logic gates of your FPGA. These copies may have their inputs and outputs connected to other signals in your design. This allows designers to reuse modules within and across designs, organize their logic hierarchically, and create vastly more complicated designs via abstraction.

## How This Applies to This Project

In the provided skeleton for this project, several subsystems are already implemented for you, including modules for:
- Video timing
- I2C communication
- Pixel rendering

These subsystems are all connected together by a top-level file: `hdmi_top.sv`, which acts as a wrapper for all these modules. A wrapper calls all of our separate modules and connects them together in one place.  

> NOTE
> some of the pre-written modules, such as `video_timing.vhd`, are written in VHDL, another hardware description language. Quartus lets you mix languages in one project, so you can instantiate a VHDL module from SystemVerilog exactly the same way as a SystemVerilog module. You do not need to edit these files.

Although these modules are pre-written, feel free to refer to the [appendices](../appendices/) for a deeper understanding of how the code works.

---
The first step in building the Pong game is to set up HDMI output. To do this, we have to instatiate all of our pre-built modules in the top-level file: `hdmi_top.sv`. We will instatiate our PLL IP core: `pll_74mhz` , then the pre-written modules: `video_timing`, `i2c_config`, and `renderer`.

---
|Back: [IP Core - Phase-Locked Loop](../set_up/02_phase_locked_loop.md) | [Top](../README.md) |Next: [Instantiating Modules](04_instantiate_pll.md)|
|---|---|---|