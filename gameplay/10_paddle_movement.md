# Implement Paddle Movement

In this step, you will write the logic to drive the movement of paddles in `game_logic.sv`.

## How to add Paddle Movement in `game_logic.sv`

### 1. Identify Where to Add Code

Open `game_logic.sv`.

Within the `game_logic` module, most of the code has been pre-written for you but one thing we need to add is paddle movement.

Navigate down to this section of the `always_ff` block:

**[INSERT SCREENSHOT: game_logic.sv paddle movement section with the FILL IN comment]**

### 2. Write paddle movement logic

Write logic to move each paddle up or down depending on its switch. Include checks to prevent them from moving out of the screen bounds.

This can be copied into the corresponding section of the skeleton code to help you implement paddle movement:

````systemverilog
// FILL IN paddle movement logic here
// left paddle movement
if (pl_up) begin
    // FILL IN logic to move the paddle upward
end else if (pl_dn) begin
    // FILL IN logic to move the paddle downward
end

// right paddle movement
// FILL IN logic similar to the left paddle

// clamp paddle positions to prevent them from extending beyond the screen
````

As you do this, here are some things to keep in mind:
- Updates must be performed on the internal values `ply_n` and `pry_n`, using `=` (not `<=`), just like the rest of the game loop. They are copied to the `pl_y` and `pr_y` outputs at the end of the block.
- You need to update the paddle position by changing the internal paddle values by the paddle velocity: `PADDLE_V`
- Look at the diagram at the top of `game_logic.sv`: y = 0 is the **top** of the screen, and y gets bigger going down.
- `ply_n` and `pry_n` are the position of the **top** edge of each paddle, and each paddle is `PADDLE_H` pixels tall.

#### Helpful note

You can use the `clamp` function in the module to bound a number between two values, like so:

````systemverilog
x = clamp(x, 0, 100);   // x is kept between 0 and 100
````

----
Compile and upload your code. This may take a while. Once you're successful, you will have a fully functional game of Pong!

---
## Congratulations!

If you've finished the challenge, you have completed the FPGA Intermediate Workshop.
Thank you, and we hope you learned something new!

Back: [Drawing Game Objects](09_draw_objects.md)