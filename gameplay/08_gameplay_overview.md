# Overview: Pong Game Play

In this part, we will connect the `game_logic` component to the `top` level file,, then write logic to drive the movement of paddles in `game_logic.sv`.

## Background: Understanding `game_logic.sv`

For this part, we will be working mostly in the `game_logic.sv` file. It is mostly pre-written for you. The game_logic module has 7 inputs and 6 outputs. Read the comments next to each port to learn more about them.

The file also contains an always_ff block, which serves as the main game loop and updates the game state every frame. The block runs on every rising edge of the pixel clock, but it only updates the game when game_clk pulses, which happens once per frame. Presently, the game loop deals with the motion of the ball, detecting collisions with the walls and paddles, and scoring logic.

You may notice that many of the output ports have internal values that are modified inside the block before being assigned out (e.g., `ball_x` is assigned from an internal value named `bx_n`, which is the one used in the game loop). The internal values are updated with `=`, so each line of the game loop immediately sees the result of the line before it. For example, the wall collision check uses the ball position that was just updated. The output ports are then all updated together at the end of the block with `<=`. Keeping these internal working values separate from the outputs keeps the game loop easy to follow and the port list clean.

---

|Back: [Drawing Rectangles on the Screen](../video_hdmi/07_draw_rectangles.md) | [Top](../README.md) |Next: [Drawing Game Objects](09_draw_objects.md)|
|---|---|---|