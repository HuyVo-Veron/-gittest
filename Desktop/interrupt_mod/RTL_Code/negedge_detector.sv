module negedge_detector #(
	DATA_WIDTH = 1
	)(
	input  logic clk,
	input  logic rst_n,
	input  logic [DATA_WIDTH - 1:0] in_neg_sig,
	output logic [DATA_WIDTH - 1:0] negedge_signal
);

logic [DATA_WIDTH-1:0] out_neg_sig_reg1;
logic [DATA_WIDTH-1:0] out_neg_sig_reg2;

always_ff @(posedge clk or negedge rst_n) begin
	if (!rst_n) begin
		out_neg_sig_reg1 <= 'b0;
		out_neg_sig_reg2 <= 'b0;
	end
	else begin
		out_neg_sig_reg1 <= in_neg_sig;
		out_neg_sig_reg2 <= out_neg_sig_reg1;
	end
end

assign negedge_signal = ~out_neg_sig_reg1 & out_neg_sig_reg2;

endmodule
