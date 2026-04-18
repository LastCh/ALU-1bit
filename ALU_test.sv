`timescale 1ns/1ps

module counter_test;

logic[1:0] sel
logic a, b, y;
logic ref;

assign ref = (sel == 2'b00) ? (~a & b) :
(sel == 2'b01) ? (a | b) :
(sel == 2'b10) ? ~(a ^ b) : 
(sel == 2'b11) ? (~a | b) : 1'bx;

initial
begin
	for (int s = 0; s < 4; s++) begin
		for (int va = 0; va < 2; va++) begin
			for (int vb = 0; vb < 2; vb++) begin
				sel = s;
				a = va;
				b = vb;
				#10;
				if (y !== ref) begin
					$display("ERROR: sel=%b, a=%b, b=%b: y=%b, ref=%b", sel, a, b, y, ref);
				end else begin
					$display("OK: sel=%b, a=%b, b=%b: y=%b, ref=%b", sel, a, b, y, ref);
				end
			end
		end
	end
	$display("Test completed");
	$stop;
end

ALU uut_inst(sel, a, b, y);

endmodule