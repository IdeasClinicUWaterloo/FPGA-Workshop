# Drawing Game Objects

In this step, we will use the `rect_display` module we wrote to draw the ball and paddles for our game of Pong.

## How to Draw Game Objects

### 1. Remove the Test Rectangle from `renderer.sv`

Open `renderer.sv`.

Remove `test_rect`, the signal `on_rect`, and their related logic because it was just a way to test if we're able to draw rectangles on our screen.

### 2. Instantiate `game_logic` in your top-level file

Open your top-level file: `vga_top.sv` (DE10-Lite) or `hdmi_top.sv` (Cyclone V).

Under the `// game_logic instantiation` comment, instantiate `game_logic` and map the proper ports, creating appropriate signals under the `// game logic signals` comment.

As you map the ports, here are some things to keep in mind:
- `clk`: the PLL 74.25 MHz clock signal, `clk_pixel`
- `game_clk`: our `frame_start` signal from the `video_timing` module
- `reset`: `~pll_locked | reset` (we don't want to run game logic until the PLL is back after a reset)
- The paddles are controlled by switches: **SW9** controls the left paddle and **SW0** controls the right paddle. When a switch is up (1) the paddle moves up, and when it is down (0) the paddle moves down. So `pl_up`, `pl_dn`, `pr_up`, `pr_dn` should map to `SW[9]`, `~SW[9]`, `SW[0]`, `~SW[0]`, respectively
- Remember to actually create the internal signals for `pl_y`, `pr_y`, `ball_x`, and `ball_y` of type `int`, and `score_l` and `score_r` of type `int unsigned`

#### Helpful Note

You should have the following ports in your `game_logic` instantiation statement:
- `clk`
- `game_clk`
- `reset`
- `pl_up`
- `pl_dn`
- `pr_up`
- `pr_dn`
- `pl_y`
- `pr_y`
- `ball_x`
- `ball_y`
- `score_l`
- `score_r`

Here is a block diagram for `game_logic` you may find useful:

**[INSERT SCREENSHOT: game_logic block diagram]**

### 3. Wire `game_logic` Signals into `renderer` in your top-level file

Still in your top-level file, we need to add all the game logic signals that we left out in previous steps to the `renderer` instantiation.

Your `renderer` instantiation statement should look like this now:

````systemverilog
// renderer instantiation
renderer renderer_inst (
	.hcount  (hcount),
	.vcount  (vcount),
	.de      (de),
	.pl_y    (pl_y),
	.pr_y    (pr_y),
	.ball_x  (ball_x),
	.ball_y  (ball_y),
	.score_l (score_l),
	.score_r (score_r),
	.rgb     (rgb)
);
````

> NOTE
> Quartus does not stop with an error if you forget to connect an input port in SystemVerilog: it only gives a warning, and the port reads as 0. If your paddles and ball all appear in the top-left corner, check that every port above is connected.

### 4. Uncomment lines in `renderer.sv`

Open `renderer.sv`.

You need to uncomment all the lines of code which include:
- The lines in the port list (i.e. `pl_y`, `pr_y`, `ball_x`, `ball_y`, `score_l`, and `score_r`)
- The module instantiations (to draw the paddles, ball and scores)

### 5. Add logic to draw the paddles and ball

Still in `renderer.sv`, go down to its **`always_comb`** block. Write logic to draw the paddles and ball.

You need to use `on_scorel`, `on_scorer`, `on_pl`, `on_pr`, and `on_ball`. You should follow the same approach you used previously to draw the test rectangle.

> TIP:
> Each of these signals is 1 when the current pixel is on that object. In SystemVerilog, `|` means "or" between single bits.

### 6. Compile and Verify

Compile and upload your code. This may take a while. If you followed the steps successfully then you should be displaying the shapes for our Pong game.

**[INSERT SCREENSHOT: Paddles, ball and scores on the monitor]**

---
|Back: [Overview: Pong Game Play](08_gameplay_overview.md)| [Top](../README.md) |Next: [Implement Paddle Movement](10_paddle_movement.md)|
|---|---|---|