// main top module for hdmi pong on the c5g board with adv7513 transmitter
// SW9 = left paddle  (up = 1 moves up, down = 0 moves down)
// SW0 = right paddle (up = 1 moves up, down = 0 moves down)
// KEY0 = reset (push-button, active-low)

module hdmi_top (
	input  logic        CLOCK_50_B5B,	// 50 mhz main board clock

	input  logic [3:0]  KEY,			// push-buttons, active-low (KEY[0] = reset)
	input  logic [9:0]  SW,				// toggle switches (SW[9], SW[0] = paddles)

	// The following signals are directly connected to the ADV7513 transmitter
	output logic [23:0] HDMI_TX_D,		// rgb pixel data
	output logic        HDMI_TX_DE,		// data enable
	output logic        HDMI_TX_HS,		// horizontal sync
	output logic        HDMI_TX_VS,		// vertical sync
	output logic        HDMI_TX_CLK,	// pixel clock

	// The following signals are used for I2C communication with the ADV7513 transmitter
	inout  wire         I2C_SDA,		// i2c data (bidirectional: both sides drive it)
	output logic        I2C_SCL			// i2c clock
);

	// pll_74mhz signals
	logic reset;		// active-high reset
	logic clk_pixel;	// 74.25 MHz clock from the PLL
	logic pll_locked;	// high once the PLL is stable

	// video timing signals
	int   hcount, vcount;
	logic hsync, vsync, de, frame_start;

	// renderer signals
	logic [23:0] rgb;

	// game logic signals
	int          pl_y, pr_y, ball_x, ball_y;
	int unsigned score_l, score_r;

	// drive reset active-high
	assign reset = ~KEY[0];

	// pll_74mhz instantiation
	pll_74mhz pll_clock (
		.refclk   (CLOCK_50_B5B),
		.rst      (reset),
		.outclk_0 (clk_pixel),
		.locked   (pll_locked)
	);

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

	// i2c instantiation
	i2c_config i2c_config_inst (
		.clk   (clk_pixel),
		.reset (~pll_locked | reset),
		.scl   (I2C_SCL),
		.sda   (I2C_SDA)
	);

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

	// game_logic instantiation
	game_logic game_logic_inst (
		.clk      (clk_pixel),
		.game_clk (frame_start),
		.reset    (~pll_locked | reset),
		.pl_up    ( SW[9]),
		.pl_dn    (~SW[9]),
		.pr_up    ( SW[0]),
		.pr_dn    (~SW[0]),
		.pl_y     (pl_y),
		.pr_y     (pr_y),
		.ball_x   (ball_x),
		.ball_y   (ball_y),
		.score_l  (score_l),
		.score_r  (score_r)
	);

	// wiring HDMI tx to generated video signals
	assign HDMI_TX_DE  = de;
	assign HDMI_TX_HS  = hsync;
	assign HDMI_TX_VS  = vsync;
	assign HDMI_TX_CLK = clk_pixel;
	assign HDMI_TX_D   = rgb;

endmodule