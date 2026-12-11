# IP Core - Phase-Locked Loop

In this part, we will learn how to set up an IP core from the Altera IP library. An IP core is a pre-built component that can be used in a project. This will be explained more in detail as we go through this workshop.

## What is an IP Core?

Intellectual property (IP) cores are reusable logic components for use in FPGA/IC/ASIC design that are the intellectual property of another party.

Designers can obtain a license to use IP cores for use in their designs, offering designers the advantage of a pre-built, pre-tested logic component. They can drastically reduce the development time of hardware designs, and as such are widely used in industry.

Intel Quartus Prime Lite comes packaged with a small library of IP cores with varying licenses. The included IP cores include cores for DSP, interface protocols, among others. It also includes the Nios family of soft-core processors; these are customizable processors implemented in HDL for the Altera family of FPGAs.

## Phase-Locked Loops (PLLs)

Several logic components we use in this workshop require a 74.25MHz clock, such as for video timing and pixel rendering. However, the DE10-Lite board we are using only includes a 50MHz clock. To generate a 74.25MHz signal from the provided 50MHz signal, we will use a device called a phase-locked loop (PLL).

At its core, a PLL generates a clock that is in-phase with another clock. Using clock dividers to pre-scale the input and feedback, a PLL may generate new clock frequencies at their output that do not drift over time with respect to their input clocks. To learn more about PLLs, see [Appendix C](../appendices/appendix_c.md).

Instead of writing this component from scratch, we can use a pre-built, pre-tested component from the Altera IP library. To do so, we use the IP library in Quartus. The MAX 10 FPGA on the DE10-Lite uses the **ALTPLL** IP core.

## How to add Phase-Locked Loop from IP library

1. Open the IP Catalogue using the Open IP Catalogue button (see below) or by pressing `Alt+7`.

   > Note: it may already be open in your project on the right.

   **[INSERT SCREENSHOT: Open IP Catalogue button]**

2. Search the IP Catalogue for **ALTPLL** and select it from the list. You can also find it under *Library > Basic Functions > Clocks; PLLs and Resets > PLL > ALTPLL*.

   > Note: if ALTPLL does not appear, check that your project's device is set to **MAX 10 (10M50DAF484C7G)** under *Assignments > Device*. The IP Catalogue only shows IP cores for the selected device family.

   **[INSERT SCREENSHOT: IP Catalogue search showing ALTPLL]**

3. In the popup, choose a name for the generated IP variation (here, we chose `pll_74mhz`) and select the **Verilog** radio button. Then, press OK.

   **[INSERT SCREENSHOT: IP variation name popup with pll_74mhz and Verilog selected]**

4. Wait for the MegaWizard to load. This may take a couple seconds.

5. In the MegaWizard, change the following parameters:

   **Parameter Settings > General/Modes** (page 1):
   - Which device speed grade will you be using: **7**
   - What is the frequency of the inclk0 input: **50.000 MHz**
   - Leave the operation mode as **normal mode**

   **[INSERT SCREENSHOT: MegaWizard page 1, General/Modes]**

   **Parameter Settings > Inputs/Lock**:
   - Make sure **Create an 'areset' input** and **Create 'locked' output** are both checked (they should be by default)

   **[INSERT SCREENSHOT: MegaWizard Inputs/Lock page]**

   **Output Clocks > clk c0**:
   - Select **Enter output clock frequency** and enter **74.25 MHz**
   - The Actual Setting should show **74.250000 MHz**, and the diagram on the left should show a ratio of **297/200** for c0
   - Leave the phase shift at 0 and the duty cycle at 50%

   **[INSERT SCREENSHOT: MegaWizard Output Clocks c0 page showing 74.25 MHz]**

   Leave every other page (Bandwidth/SS, Clock switchover, PLL Reconfiguration, clk c1 to c4, EDA) at its default settings.

6. On the **Summary** page, leave the default files checked and click **Finish**.

   **[INSERT SCREENSHOT: MegaWizard Summary page]**

   **Troubleshooting:**

   If you receive a popup saying the MegaWizard will overwrite an existing `pll_74mhz.ppf` file, press OK. This happens if a PLL with the same name was generated before.

7. If you receive a popup asking to add the generated IP variation file to the project, check the box and press Yes.

   **[INSERT SCREENSHOT: Add IP variation to project popup]**

   If no popup appears, add it manually: go to *Project > Add/Remove Files in Project*, select `pll_74mhz.qip`, and press Add, then OK.

The PLL IP variation is now available to use as a module in the project.

To see the generated design files, find the project navigator (on the left of the screen). In the dropdown menu at the top of the project navigator, select **IP Components**. Right click on the PLL component you just generated and select *Locate Node > Locate in Design File* to open the generated design file. Near the top of `pll_74mhz.v`, you can see the PLL's ports: `inclk0`, `areset`, `c0` and `locked`.

**[INSERT SCREENSHOT: IP Components view and Locate in Design File]**

If you have completed these steps successfully, you should see this in your project's file directory:

**[INSERT SCREENSHOT: Project folder showing pll_74mhz.v, pll_74mhz.qip, pll_74mhz.ppf and pll_74mhz_bb.v]**

You will instantiate and connect this PLL in a later step.

<br>

Back: [Project setup](01_project_setup.md)	[Top](../README.md)	Next: [Overview: Setting Up Video over VGA](../video_hdmi/03B_video_vga_overview_de10-lite.md)