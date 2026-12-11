//draws the pong paddles, ball, border, and the scores using a tiny 8x12 font

module renderer #(
	parameter int H_ACTIVE = 1280, //active horizontal area, cols of pixels 
	parameter int V_ACTIVE = 720	//active vertical area, rows of pixels
) (
	input int hcount, //current horizontal position on the screen
	input int vcount, //current vertical position on the screen
	input logic de, //whether we're in the visible area of the screen
	
// game data, to be uncommented in part 6
 input  int          pl_y,       // the left player's current y pos
 input  int          pr_y,       // the right player's current y pos
 input  int          ball_x,     // the ball's current x position
 input  int          ball_y,     // the ball's current y position
 input  int unsigned score_l,    // the left player's score
 input  int unsigned score_r,    // the right player's score
	
	output logic [23:0] rgb //the color of the current pixel
);

	// constants for drawing the game
	localparam int PADDLE_H = 100;                    // height of the paddles, in px
	localparam int PADDLE_W = 12;                     // width of the paddles, in px
	localparam int BALL_R   = 10;                     // radius of the ball, in px
	localparam int PL_X     = 40;                     // position of the left player on screen
	localparam int PR_X     = H_ACTIVE - 40 - PADDLE_W; // position of the right player on screen

	// signals to track what game object occupies the current pixel
	logic on_scorel, on_scorer, on_pl, on_pr, on_ball;

	// modules to draw game, to be uncommented in Step 9

	// module to render left score
	numeric_display score_l_render (
		.pos_x  (H_ACTIVE/2 - 16),
		.pos_y  (16),
		.hcount (hcount),
		.vcount (vcount),
		.num    (score_l[3:0]),
		.lit    (on_scorel)
	);

	// module to render right score
	numeric_display score_r_render (
		.pos_x  (H_ACTIVE/2 + 16),
		.pos_y  (16),
		.hcount (hcount),
		.vcount (vcount),
		.num    (score_r[3:0]),
		.lit    (on_scorer)
	);

	rect_display paddle_l (
		.hcount (hcount),
		.vcount (vcount),
		.x1     (PL_X),
		.x2     (PL_X + PADDLE_W),
		.y1     (pl_y),
		.y2     (pl_y + PADDLE_H),
		.lit    (on_pl)
	);

	rect_display paddle_r (
		.hcount (hcount),
		.vcount (vcount),
		.x1     (PR_X),
		.x2     (PR_X + PADDLE_W),
		.y1     (pr_y),
		.y2     (pr_y + PADDLE_H),
		.lit    (on_pr)
	);

	rect_display ball (
		.hcount (hcount),
		.vcount (vcount),
		.x1     (ball_x - BALL_R),
		.x2     (ball_x + BALL_R),
		.y1     (ball_y - BALL_R),
		.y2     (ball_y + BALL_R),
		.lit    (on_ball)
	);

	// runs every time the current pixel changes
	always_comb begin
		if (de == 1'b0) begin
			// do not output color when we're outside visible area
			rgb = 24'h000000;
		end else begin
			// logic for test pattern/choosing a color goes here
			if (on_scorer | on_scorel | on_ball | on_pr | on_pl) begin
				rgb = 24'hFFFFFF;
			end else begin
				rgb = 24'h000000;
			end
		end
	end

endmodule