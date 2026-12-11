// keeps track of game state, including player movement, ball movement, scores, and serving
// all positions are in screen-space coordinates, where 1 unit of movement corresponds to 1 pixel on the screen
// the orientation of the axes are as shown here:
// +-------> +x
// |
// |
// |
// v
// +y

module game_logic #(
	parameter int H_ACTIVE = 1280,	// active horizontal area, cols of pixels
	parameter int V_ACTIVE = 720	// active vertical area, rows of pixels
) (
	input  logic        clk,			// pixel clock to ensure updates happen in synchrony with pixel timing
	input  logic        game_clk,		// game clock to time game updates to each frame
	input  logic        reset,			// game reset signal
	input  logic        pl_up, pl_dn,	// whether left paddle should move up/down
	input  logic        pr_up, pr_dn,	// whether right paddle should move up/down
	output int          pl_y,			// left player y position
	output int          pr_y,			// right player y position
	output int          ball_x,			// ball x position
	output int          ball_y,			// ball y position
	output int unsigned score_l,		// score of left player
	output int unsigned score_r			// score of right player
);

	localparam int PADDLE_H = 100;		// height of the paddles, in px
	localparam int PADDLE_W = 12;		// width of the paddles, in px
	localparam int BALL_R   = 10;		// radius of the ball, in px
	localparam int PL_X     = 40;						// position of the left player on screen
	localparam int PR_X     = H_ACTIVE - 40 - PADDLE_W;	// position of the right player on screen

	localparam int PADDLE_V       = 4;						// move speed of the paddles in px/frame
	localparam int SERVE_DUR      = 40;						// duration of the serving phase, in frames
	localparam int PADDLE_RESET_Y = V_ACTIVE - PADDLE_H/2;	// initial position of paddles after reset

	// function to maintain a value between two bounds by limiting the extreme values
	//   out
	//    |
	// max|     --
	//    |    /
	//    |   /
	//    |  /
	// min|--
	//    |
	//    +--------
	//      input
	function automatic int clamp(int x, int min, int max);
		if (x >= max)
			return max;		// when above upper limit, return upper limit
		else if (x <= min)
			return min;		// when below lower limit, return lower limit
		else
			return x;		// if within bounds, return original value
	endfunction

	// internal values for the game state
	// (in VHDL these were process variables, because "out" ports can't be read back)
	int ply_n, pry_n;		// internal values for paddle positions
	int bx_n, by_n;			// internal values for ball position
	int vx, vy;				// internal values for ball velocity
	int sn_l, sn_r;			// internal values for player scores
	int serve_countdown;	// number of frames remaining in serve phase

	// main game loop: runs on every rising edge of the pixel clock
	always_ff @(posedge clk) begin
		if (reset) begin
			// reset our internal values when reset pressed
			ply_n = PADDLE_RESET_Y;
			pry_n = PADDLE_RESET_Y;
			bx_n  = H_ACTIVE/2;
			by_n  = V_ACTIVE/2;
			vx    = 2;		// horizontal: 4 px per frame (= 240 px/s)
			vy    = 3;		// vertical:   3 px per frame

			sn_l  = 0;
			sn_r  = 0;

		end else if (game_clk) begin

			// update ball position
			bx_n = bx_n + vx;
			by_n = by_n + vy;

			// ball-wall collision handling
			if (by_n < BALL_R) begin
				by_n = (BALL_R + BALL_R) - by_n;
				vy   = -vy;
			end else if (by_n >= V_ACTIVE - BALL_R) begin
				by_n = (V_ACTIVE + V_ACTIVE - BALL_R - BALL_R) - by_n;
				vy   = -vy;
			end

			// ball-paddle collision handling
			if ((vx < 0) &&
				(bx_n + BALL_R > PL_X) && (bx_n - BALL_R <= PL_X + PADDLE_W) &&
				(by_n + BALL_R >= ply_n) && (by_n - BALL_R <= ply_n + PADDLE_H)) begin
				vx   = -vx;
				bx_n = PL_X + PADDLE_W + BALL_R;
			end else if ((vx > 0) &&
				(bx_n + BALL_R >= PR_X) && (bx_n - BALL_R < PR_X + PADDLE_W) &&
				(by_n + BALL_R >= pry_n) && (by_n - BALL_R <= pry_n + PADDLE_H)) begin
				vx   = -vx;
				bx_n = PR_X - BALL_R;
			end

			// goal handling
			if (bx_n < 0) begin
				sn_r = sn_r + 1;
				bx_n = H_ACTIVE/2;
				by_n = V_ACTIVE/2;
			end else if (bx_n > H_ACTIVE) begin
				sn_l = sn_l + 1;
				bx_n = H_ACTIVE/2;
				by_n = V_ACTIVE/2;
			end

			// game over condition
			if ((sn_l > 9) || (sn_r > 9)) begin
				sn_l = 0;
				sn_r = 0;
			end

			// FILL IN paddle movement logic here
			
			// left paddle movement
			if (pl_up) begin
				 ply_n = ply_n - PADDLE_V;   // up the screen = smaller y
			end else if (pl_dn) begin
				 ply_n = ply_n + PADDLE_V;   // down the screen = bigger y
			end

			// right paddle movement
			if (pr_up) begin
				 pry_n = pry_n - PADDLE_V;
			end else if (pr_dn) begin
				 pry_n = pry_n + PADDLE_V;
			end

			// clamp paddle positions to prevent them from extending beyond the screen
			ply_n = clamp(ply_n, 0, V_ACTIVE - PADDLE_H);
			pry_n = clamp(pry_n, 0, V_ACTIVE - PADDLE_H);


		end

		// synchronizing external signals with internal values
		pl_y    <= ply_n;
		pr_y    <= pry_n;
		ball_x  <= bx_n;
		ball_y  <= by_n;
		score_l <= sn_l;
		score_r <= sn_r;
	end

endmodule