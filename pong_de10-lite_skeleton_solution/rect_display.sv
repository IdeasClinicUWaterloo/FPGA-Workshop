// decides whether the current pixel is inside a rectangle

module rect_display (
	input  int   hcount,	// horizontal position of current pixel
	input  int   vcount,	// vertical position of current pixel
	input  int   x1,		// left edge position
	input  int   x2,		// right edge position
	input  int   y1,		// top edge position
	input  int   y2,		// bottom edge position
	output logic lit		// whether pixel is inside specified rectangle
);

	always_comb begin
		if ((hcount >= x1) && (hcount < x2) &&
		    (vcount >= y1) && (vcount < y2)) begin
			lit = 1'b1;
		end else begin
			lit = 1'b0;
		end
	end

endmodule