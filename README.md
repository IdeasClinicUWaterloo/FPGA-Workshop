---
title: 'FPGA Intermediate Activity'
author: 'Chris Rennick, Fareed Rasheed, Hailey Doleweerd, Orion Bruckman, Caitlyn Kwan, Arushi Basu, Nancy Nelson'
---

> [!WARNING]
> This is a complex workshop.
> Please read each page completely from top to bottom before starting the work on that page.

# Welcome to the FPGA Intermediate Workshop!

Start with installing Quartus using the instructions [here.](https://github.com/IdeasClinicUWaterloo/FPGA-Workshop/blob/d409c8767ecffe856047f44dd109682b47c48676/intro_workshop/quartus_install.ipynb)

The [Introductory Workshop](https://github.com/IdeasClinicUWaterloo/FPGA-Workshop/blob/d409c8767ecffe856047f44dd109682b47c48676/intro_workshop/README.md) will teach you about FPGAs. After learning some fundamental concepts, you will be prepared to do the Intermediate FPGA workshop outlined below.

In this workshop, you will build a functional version of Pong. You will combine several pre-built elements with your own System Verilog code to display patterns over HDMI or VGA, keep track of game objects and state, and render the game. By the end of this workshop, you should be able to: 

- Understand the advantages of licensed IP cores and how to use them in Quartus Prime 
- Learn how to write reusable logic and integrate multiple components together to create a cohesive product 
- Know how and when to use conditional assignments 

# Required Materials 

- FPGA development board (MAX10 De10-Lite or Cyclone V)
- USB-A to USB-B cable for programming
- 12 V Power Supply for Cyclone V board
- Monitor
- VGA/HDMI cable
- Project files from this repository
- Intel Quartus Prime Lite Edition installed.
  [Click here for instructions on how to install Quartus](../../quartus_setup/README.md)


# Table of Contents

This workshop is broken up into a series of guided steps. 

Each section will introduce you to several key concepts that will help you build your own Pong game.

### Setting up 
1. [Set up your project](set_up/01_project_setup.md)
2. [IP Core - Phase-Locked Loop (for Cyclone - V)](02A_phase_locked_loop_cyclone-v.md) OR [IP Core - Phase-Locked Loop (for De10-Lite)](02B_phase_locked_loop_de10-lite.md)

### Setting Up Video 
3. [Overview: Setting Up Video over HDMI](video_hdmi/03A_video_hdmi_overview_cyclone-v.md) OR [Overview: Setting Up Video over HDMI](video_hdmi/03B_video_vga_overview_de10-lite.md)
4. [Instantiating Modules](video_hdmi/04_instantiate_pll.md)
5. [Instantiating Local Modules](video_hdmi/05_instantiate_local_modules.md)
6. [Connecting the FPGA to a VGA/HDMI Monitor](video_hdmi/06_display_over_hdmi.md)
7. [Drawing Rectangles on the Screen](video_hdmi/07_draw_rectangles.md)

### Pong Game Play
8. [Overview: Pong Game Play](gameplay/08_gameplay_overview.md)
9. [Drawing Game Objects](gameplay/09_draw_objects.md)
10. [Implement Paddle Movement](gameplay/10_paddle_movement.md)

## Helpful Guides

These appendices provide extra information about the parts that make up the Pong game.
They're helpful if you want a deeper dive on what we are doing.

11. [Appendix A: An overview of the I2C protocol for HDMI](appendices/appendix_a.md)
12. [Appendix B: Using the ADV7513 HDMI transmitter](appendices/appendix_b.md)
13. [Appendix C: Getting started with phase-locked loops](appendices/appendix_c.md)
14. [Appendix D: Getting started with state machines](appendices/appendix_d.md)

---
Next: [Set up your project](set_up/01_project_setup.md)
