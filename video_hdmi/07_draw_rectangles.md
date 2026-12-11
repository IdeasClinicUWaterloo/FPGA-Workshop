# Drawing Rectangles on the Screen

In this section, you will get an opportunity to write your own module and integrate it with the rest of the logic. We will write a module to help display a rectangle at an arbitrary position on-screen. 

Later in the workshop, this same module will be reused to draw the ball and paddles for the game.

## How Do Computer Graphics Work?

Displays are (typically) made up of grids of square pixels. Each pixel can display a range of visible colors by combining varying levels of red, green, and blue light. To see how these elementary colors combine to form different colors, see this interactive tool. 

For most display applications, a standard coordinate system is used to describe the position of a pixel. 

In this coordinate system, `(0,0)` is the top-left corner of the screen. The x-axis increases from left to right, from `0` to `width - 1`, where width is the width of the screen in pixels. Similarly, the y-axis increases from top to bottom, `0` to `height-1`. 

![Screen-space coordinate system](../assets/screen_coor_system.png)

## How to Implement `rect_display`

### 1. Open `rect_display.sv`

In Quartus, open `rect_display.sv`, which is provided in the skeleton project. It contains an empty template for the module that you will fill in.

### 2. Write SystemVerilog for `rect_display`

### Module port list
Fill in the port list with:
- Six `int` inputs describing the current pixel position and rectangle boundaries
- One `logic` output indicating whether the pixel is inside the rectangle

The ports that need to be declared are the following:
- `hcount`: x-pos of current pixel
- `vcount`: y-pos of current pixel
- `x1`: x-pos of left side of rectangle
- `x2`: x-pos of right side of rectangle
- `y1`: y-pos of top of rectangle
- `y2`: y-pos of bottom of rectangle
- `lit`: whether the current pixel is on the rectangle

````systemverilog
module rect_display (
	// Fill in your input and output signals here
);
````

> NOTE
> Separate the ports with commas, and do not put a comma after the last one.

### Module logic

Write logic to set the output signal `lit` to `1'b1` when the current pixel is in the rectangle, and `1'b0` otherwise.

As you write this logic, think about whether the x and y-coordinates of the current pixel are inside the region defined by the rectangle's boundaries.

**It is useful to know that the monitor used in this design has the resolution: 1280 x 720 pixels.**

````systemverilog
	always_comb begin
		// Fill in your logic here
		// Use an if statement to set lit to 1 when hcount and vcount are within the bounds
	end

endmodule
````

Remember that `lit` must be given a value on **every** path through your `always_comb` block, so your `if` needs an `else`.

### 3. Use `rect_display` in `renderer.sv`

### 3.1 Open `renderer.sv`

Open `renderer.sv` in your current project.


### 3.2 Declare the rectangle output signal

You must now create a signal to store the `lit` output from `rect_display`.

This can be copied and pasted under the `// signals to track what game object occupies the current pixel` comment:
````systemverilog
logic on_rect;
````

### 3.3 Instantiate `rect_display`
You need to now write the instantiation for a copy of your rectangle module (like you did for the PLL).

This can be copied and pasted into the module body, before the `always_comb` block:

````systemverilog
rect_display test_rect (
	// Fill in the rest of your input and output signals here
	.lit (on_rect)
);
````

As you do this, here are some things to keep in mind:
- You can directly assign numeric values to the `x1`, `x2`, `y1`, and `y2` ports to draw your rectangle, for example `.x1 (610)`.

Here is the block diagram that you may find useful:

**[INSERT SCREENSHOT: renderer block diagram with test_rect]**

### 3.4 Use lit to draw the rectangle

Replace the test pattern you wrote earlier with logic that uses the `lit` output (that is being stored in `on_rect`) to draw a rectangle on screen.

The `lit` output from `rect_display` tells you whether the current pixel is inside the rectangle's boundaries and is used by `renderer` to color only those pixels, with all others left black.

### 3.5 Compile and Verify

Compile and upload your program to the board. If it is working correctly, the board should be displaying a rectangle similar to this:

![**\[INSERT SCREENSHOT: Rectangle on the monitor\]**](../assets/rectangle_display.png)

The above example has a rectangle with the following bounds:
- `x1`: 610 pixels
- `x2`: 670 pixels
- `y1`: 180 pixels
- `y2`: 540 pixels

---
Once you can successfully display a rectangle, continue to the next part to implement our Pong game!

---
|Back: [Connecting the FPGA to a Monitor](06_display_over_hdmi.md) | [Top](../README.md) |Next: [Overview: Pong Game Play](../gameplay/08_gameplay_overview.md)|
|---|---|---|
