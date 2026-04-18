module DE2_115_GOLDEN_TOP(

	//////// CLOCK //////////
	input logic CLOCK_50,

	//////// LED //////////
	output logic [8:0] LEDG,
	output logic [17:0] LEDR,

	//////// KEY //////////
	input logic [3:0] KEY,

	//////// SW //////////
	input logic [17:0] SW,

	//////// SEG7 //////////
	output logic [6:0] HEX0,
	output logic [6:0] HEX1,
	output logic [6:0] HEX2,
	output logic [6:0] HEX3,
	output logic [6:0] HEX4,
	output logic [6:0] HEX5,
	output logic [6:0] HEX6,
	output logic [6:0] HEX7

);

    logic a, b, y;
    logic [1:0] sel;
    
    //Keys return 1 when not pressed, 0 when pressed, so we invert values for easier understanding
    assign a = ~KEY[0];
    assign b = ~KEY[1];
    assign sel = SW[1:0];
    bit_alu bit_alu_inst (
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );
    assign LEDG[0] = y;
    
    //Show current function number on HEX0 (1 - off, 0 - on)
    always_comb
    begin
        case (sel)
        2'b00: HEX0 = 7'b1000000;
        2'b01: HEX0 = 7'b1111001;
        2'b10: HEX0 = 7'b0100100;
        2'b11: HEX0 = 7'b0110000;
        default: HEX0 = '1;
        endcase
    end
    //fill other with ones (off)
    assign HEX1 = '1;
    assign HEX2 = '1;
    assign HEX3 = '1;
    assign HEX4 = '1;
    assign HEX5 = '1;
    assign HEX6 = '1;
    assign HEX7 = '1;

endmodule
