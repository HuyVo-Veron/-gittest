module posedge_detector#(
	DATA_WIDTH = 1
	)(
	input  logic clk,
	input  logic rst_n,
	input  logic [DATA_WIDTH-1:0] in_pos_sig,
	output logic [DATA_WIDTH-1:0] posedge_signal
);

logic [DATA_WIDTH-1:0] out_pos_sig_reg1;
logic [DATA_WIDTH-1:0] out_pos_sig_reg2;

always_ff @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
		out_pos_sig_reg1 <= 'b0;
		out_pos_sig_reg2 <= 'b0;
	end
	else begin
		out_pos_sig_reg1 <= in_pos_sig;
		out_pos_sig_reg2 <= out_pos_sig_reg1;
	end
end

assign posedge_signal = out_pos_sig_reg1 & ~(out_pos_sig_reg2);

endmodule
