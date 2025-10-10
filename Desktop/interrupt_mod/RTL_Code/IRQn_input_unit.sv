module IRQn_input_unit(
  // Global signals
  input  logic clk                   ,
  input  logic rst_n                 ,
  input  logic [15:0] IER_dataout    ,
  input  logic [31:0] ISCR_dataout,
  input  logic [15:0] IRQA,
  input  logic [15:0] IRQB,
  input  logic [15:0] ITSR_dataout,
  input  logic Disel,
  input  logic DTC_activate,
  input  logic [15:0] datain,
  input  logic wren_ISR,
  input  logic interrupt_exception_handling,
 
  output logic [31:0] ISR_dataout,
  output logic [15:0] IRQ_req
);
    logic [15:0] IRQn_clr;
    logic [15:0] mux_out;
    logic [31:0] ISR_datain;
    logic [15:0] IER;
    logic [15:0] IRQ;
    assign ISR_datain[31:16] = 16'b0;
    logic [15:0] IRQn;
    logic [15:0] negedge_signal;
    logic [15:0] posedge_signal;
    logic [15:0] low_level_signal;
    logic [15:0] or_ISCR;
    
    assign IRQn = (~ITSR_dataout & ~IRQA) | (ITSR_dataout & ~IRQB);
    negedge_detector #(
	    .DATA_WIDTH(16)
	    ) negedge_detector_1 (
                     .clk(clk),
                     .rst_n(rst_n),
                     .in_neg_sig(IRQn),
        	     .negedge_signal(negedge_signal)		     
    );
            
    posedge_detector #(
	    .DATA_WIDTH(16)
	    ) posedge_detector_1 (
                     .clk(clk),
                     .rst_n(rst_n),
                     .in_pos_sig(IRQn),
        	     .posedge_signal(posedge_signal)		     
    );
    genvar i;
    generate
        for(i = 0; i < 16; i++) begin : gen_IRQ_function
	    assign or_ISCR[i] = ISCR_dataout[2*i] | ISCR_dataout[2*i+1];
	end
    endgenerate
 
    always_comb begin
	for(int j = 0; j < 16; j++) begin
            case({ISCR_dataout[2*j+1], ISCR_dataout[2*j]})
                2'b00: mux_out[j] = ~IRQn[j];
    	        2'b01: mux_out[j] = negedge_signal[j];
    	        2'b10: mux_out[j] = posedge_signal[j];
    	        2'b11: mux_out[j] = negedge_signal[j] | posedge_signal[j];
    	        default: mux_out[j] = 1'b0;
            endcase
        end	    
    end
    assign ISR_datain[15:0] = (mux_out | ISR_dataout[15:0]) & ~IRQn_clr;
    
    assign IRQn_clr = (datain & {16{wren_ISR}}) | (interrupt_exception_handling & ~or_ISCR & ~IRQn) 
                                                | (interrupt_exception_handling &  or_ISCR  & IRQn) 
					        | {16{Disel & DTC_activate}}; 

    always_ff @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
           ISR_dataout <= 32'b0;
        end else begin 
           ISR_dataout <= ISR_datain;
	end
    end
    assign IRQ = ISR_dataout[15:0] & IER_dataout;

    generate
        for(i = 0; i < 16; i++) begin : gen_reverse
            assign IRQ_req[i] = IRQ[15-i];
        end
    endgenerate
endmodule : IRQn_input_unit
