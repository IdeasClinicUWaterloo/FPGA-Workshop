# Connecting the FPGA to a Monitor

Now that the video-related modules have been instantiated, we need to connect their outputs to the video connector on the FPGA board. This step is different for each board, so follow the section for yours.

## DE10-Lite: Connecting to a VGA Monitor

### Background: VGA output

The DE10-Lite has a VGA connector wired directly to the FPGA. Each colour (red, green and blue) gets **4 bits**, which the board turns into an analogue voltage using resistors. Alongside the colours, the monitor only needs the horizontal and vertical sync signals: it works out the timing from those two alone, so there is no data enable or pixel clock pin.

Our `renderer` produces 24-bit colour (8 bits per colour), so we send the **top 4 bits** of each colour to the VGA pins. These are the most significant bits, which carry most of the brightness.

```
rgb bit:  23 ...... 16 | 15 ...... 8 | 7 ....... 0
          [   RED    ] | [  GREEN  ] | [  BLUE   ]
          23:20 used   | 15:12 used  | 7:4 used
```

### How to Connect Video Signals in `vga_top.sv`
Under the `// wiring VGA outputs to generated video signals` comment, assign the output ports `VGA_R`, `VGA_G` and `VGA_B` to the top 4 bits of each colour in `rgb`, and `VGA_HS` and `VGA_VS` to `hsync` and `vsync`.

You can copy and paste this into the module body:
````systemverilog
// wiring VGA outputs to generated video signals
assign VGA_R  = rgb[23:20];
assign VGA_G  = rgb[15:12];
assign VGA_B  = rgb[7:4];
assign VGA_HS = hsync;
assign VGA_VS = vsync;
````

> NOTE
>VGA has no data enable pin, so the monitor can't tell when it's in a blanking period. That's why renderer outputs black whenever de is 0: it keeps the colour pins at 0 during blanking, which is what VGA monitors expect

## Cyclone V: Connecting to an HDMI Monitor

### Background: ADV7513 HDMI encoder

The Cyclone V board uses an ADV7513 HDMI encoder to interface with an HDMI-enabled display. The `i2c_config` module uses I2C communication to power on and configure the encoder. Then we send the display data (consisting of 24 bits of RGB data, horizontal and vertical sync signals, a pixel clock, and a data enable signal) to the encoder on its own pins.

### How to Connect Video Signals in `hdmi_top.sv`
Under the `// wiring HDMI tx to generated video signals` comment, assign the output ports `HDMI_TX_DE`, `HDMI_TX_HS`, `HDMI_TX_VS`, `HDMI_TX_CLK` and `HDMI_TX_D` to `de`, `hsync`, `vsync`, `clk_pixel` and `rgb`, respectively.

You can copy and paste this into the module body:
````systemverilog
// wiring HDMI tx to generated video signals
assign HDMI_TX_DE  = de;
assign HDMI_TX_HS  = hsync;
assign HDMI_TX_VS  = vsync;
assign HDMI_TX_CLK = clk_pixel;
assign HDMI_TX_D   = rgb;
````

## Compile and Upload

Compile and upload your program to the board. This may take a moment. If it is working correctly, the board should be displaying a completely white screen.

**[INSERT SCREENSHOT: White screen on the monitor]**

#### Helpful note

You can use the RTL Viewer and compare your design to the screenshot below to verify your implementation.

**DE10-Lite:**

**[INSERT SCREENSHOT: RTL Viewer of vga_top for the white screen]**

**Cyclone V:**

**[INSERT SCREENSHOT: RTL Viewer of hdmi_top for the white screen]**

## Your Turn: Display a Test Pattern

With the video system working, we will now write some logic to display a pattern on the monitor. We will use the provided `renderer` module to interface with the video timing signals and choose a color for each pixel on the display.

### 1. Identify Where to Add Code in `renderer.sv`

Open `renderer.sv` and go down to its **`always_comb`** block. An `always_comb` block describes combinational logic: it re-runs whenever any signal it reads changes, so here it runs every time the current pixel changes.

**[INSERT SCREENSHOT: renderer.sv always_comb block for the white screen]**

Here's some key notes about the code:
- `hcount`: the horizontal/x position of the current pixel
- `vcount`: the vertical/y position of the current pixel
- `de`: whether we should be drawing to the screen
- `rgb`: the RGB color to draw on the pixel specified by `hcount` and `vcount`

### 2. Write a test pattern
For this part of the project, you will write logic to display a pattern in `renderer`. Feel free to be creative and try something without knowing what the result will be.

You can do this by replacing this:

````systemverilog
// logic for test pattern/choosing a color goes here
rgb = 24'hFFFFFF;
````

with your test pattern.

Some options for ways to generate the pattern include:
- Assigning red, green, and blue values based on bits in `hcount` and `vcount`
- Color every other pixel white, alternating colors every frame
- Draw a checkerboard with different size squares in red, green, and blue

**Warning**: this step may produce flashing patterns that can trigger seizures for people with photosensitive epilepsy.

### Helpful notes

Bit *k* of `hcount` flips every 2<sup>*k*</sup> pixels, so a single bit makes stripes 2<sup>*k*</sup> pixels wide, and a group of 8 bits used as a colour value makes a gradient.

Inside `always_comb`, use `=` to assign values, and make sure `rgb` gets a value on **every** path through your logic. For example, an `if` without an `else` leaves `rgb` unassigned on one path, and Quartus will build unwanted memory (a latch) to hold its old value.

One example of a simple test pattern that you can copy and paste would be:
````systemverilog
// logic for test pattern/choosing a color goes here
rgb[7:0]   = hcount_vec[7:0];
rgb[15:8]  = hcount_vec[9:2];
rgb[23:16] = vcount_vec[7:0];
````

> NOTE
> **DE10-Lite:** only the top 4 bits of each colour reach the VGA pins, so smooth gradients appear as visible bands of 16 brightness steps instead of 256. This is expected.

### 3. Compile and Verify
Compile and upload your program to the board. This may take a while. If it is working correctly, the board should be displaying a test pattern:

**[INSERT SCREENSHOT: Example test pattern on the monitor]**

This screenshot is displaying the provided example test pattern but you can also just display a different solid colour or something else if you wish.

---
Now that we've connected our FPGA board to our display, we can now start drawing objects!

---
|Back: [Instantiating Local Modules](05_instatiate_local_.md) | [Top](../README.md) |Next: [Drawing Rectangles on the Screen](07_draw_rectangles.md)|
|---|---|---|