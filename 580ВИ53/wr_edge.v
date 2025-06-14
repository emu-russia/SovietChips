`timescale 1ns/1ns

module edge_test();

	reg wr_pad;
	reg ck1;
	always #8 ck1 = ~ck1;

	wire wr_edge;
	edge_detect e1 (.in(wr_pad), .out(wr_edge));

	initial begin
		$display("Running edge_test");

		ck1 = 1'b0;

		$dumpfile("edge_test.vcd");
		$dumpvars(0, edge_test);

		wr_pad = 1'b0;
		repeat (10) @ (posedge ck1);
		wr_pad = 1'b1;
		repeat (10) @ (posedge ck1);
		wr_pad = 1'b0;
		repeat (40) @ (posedge ck1);

		$finish;
	end

endmodule // edge_test

module edge_detect (in, out);

	input wire in;
	output wire out;

	wire t1;
	wire t2;
	wire t3;

	not #3 (t1, in);
	not #3 (t2, t1);
	not #3 (t3, in);
	nand #3 (out, t2, t3);

endmodule // edge_detect