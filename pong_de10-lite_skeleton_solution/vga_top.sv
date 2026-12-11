// main top module for VGA pong on the DE10-Lite (MAX 10) board
// SW0 = right paddle  (up = 1 moves up, down = 0 moves down)
// SW9 = left paddle (up = 1 moves up, down = 0 moves down)
// KEY0 = reset (push-button, active-low)

module vga_top (
    input  logic        clk_50,  // 50 MHz main board clock

    input  logic [1:0]  KEY,            // push-buttons, active-low (KEY[0] = reset)
    input  logic [9:0]  SW,             // toggle switches (SW[0], SW[1] = paddles)

    // The following signals go straight to the VGA connector
    // (the DE10-Lite turns each 4-bit colour into an analogue voltage with resistors)
    output logic [3:0]  VGA_R,          // red   (4 bits)
    output logic [3:0]  VGA_G,          // green (4 bits)
    output logic [3:0]  VGA_B,          // blue  (4 bits)
    output logic        VGA_HS,         // horizontal sync
    output logic        VGA_VS          // vertical sync
);

	// pll_74mhz signals
	logic reset;       // active-high reset
	logic clk_pixel;   // 74.25 MHz clock from the PLL
	logic pll_locked;  // high once the PLL is stable

	// video timing signals
	int   hcount, vcount;
	logic hsync, vsync, de, frame_start;

	// renderer signals
	logic [23:0] rgb;

	// game logic signals
	int pl_y, pr_y, ball_x, ball_y;
	int unsigned score_l, score_r;

	// drive reset active-high
	assign reset = ~KEY[0];

	// pll_74mhz instantiation
	pll_74mhz pll_clock (
		 .inclk0 (clk_50),
		 .areset (reset),
		 .c0     (clk_pixel),
		 .locked (pll_locked)
	);

	// video timing instantiation
	video_timing video_timing_inst (
		 .clk         (clk_pixel),
		 .reset       (~pll_locked | reset),   // an expression is allowed in a port connection
		 .hcount      (hcount),
		 .vcount      (vcount),
		 .hsync       (hsync),
		 .vsync       (vsync),
		 .de          (de),
		 .frame_start (frame_start)
	);

    // renderer instantiation
	 renderer renderer_inst (
		.hcount(hcount),
		.vcount(vcount),
		.de(de),
		.pl_y(pl_y), 
		.pr_y(pr_y), 
		.ball_x(ball_x), 
		.ball_y(ball_y),
		.score_l(score_l), 
		.score_r(score_r),
		.rgb(rgb)
	 );
	 
    // game_logic instantiation
	 game_logic game_logic_inst (
		.clk(clk_pixel),
		.game_clk(frame_start),
		.reset(~pll_locked | reset),
		.pr_up(SW[0]),
		.pr_dn(~SW[0]),
		.pl_up(SW[9]),
		.pl_dn(~SW[9]),
		.pl_y(pl_y),
		.pr_y(pr_y),
		.ball_x(ball_x),
		.ball_y(ball_y),
		.score_l(score_l),
		.score_r(score_r)
	 );

    // wiring VGA outputs to generated video signals
	 assign VGA_R = rgb[23:20];
	 assign VGA_G = rgb[15:12];
	 assign VGA_B= rgb[7:4];
	 assign VGA_HS = hsync;
	 assign VGA_VS = vsync;

endmodule