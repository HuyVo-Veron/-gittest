module priority_determination(
  // Control input
  input  logic clk,
  input  logic [2:0] EXR,
  input  logic INTM0,
  input  logic INTM1,
  input  logic NMI_req,
  input  logic rst_n,
  input  logic I_bit,
  input  logic [223:0] internal_interrupt,
  input  logic [15:0] IPRA, 
  input  logic [15:0] IPRB, 
  input  logic [15:0] IPRC, 
  input  logic [15:0] IPRD, 
  input  logic [15:0] IPRE, 
  input  logic [15:0] IPRF, 
  input  logic [15:0] IPRG, 
  input  logic [15:0] IPRH, 
  input  logic [15:0] IPRI, 
  input  logic [15:0] IPRJ, 
  input  logic [15:0] IPRK, 
  input  logic [15:0] IPRL, 
  input  logic [15:0] IPRM, 
  input  logic [15:0] IPRN, 
  // External request
  input  logic [0:15] IRQ_req   ,
  // Output
  output interrupt_request_signal,
  output [7:0] vector_number
);
    logic [2:0] max_priority;	   

    logic [239:0] interrupt_activated;
    logic [153:0] IPR_EN;
    logic [239:0] priority_selected;
    logic [0:239] interrupt_accepted;

    logic [7:0] sel_enc; 
    logic [7:0] out_mux_256;
    
    logic [7:0]  out_mux_M0;



    max_priority_block max_priority_block_1 (
	.IRQ_req(IRQ_req),
	.internal_interrupt(internal_interrupt),
	.IPRA(IPRA),
	.IPRB(IPRB),
	.IPRC(IPRC),
	.IPRD(IPRD),
	.IPRE(IPRE),
	.IPRF(IPRF),
	.IPRG(IPRG),
	.IPRH(IPRH),
	.IPRI(IPRI),
	.IPRJ(IPRJ),
	.IPRK(IPRK),
	.IPRL(IPRL),
	.IPRM(IPRM),
	.IPRN(IPRN),
        // Output
        .max_priority(max_priority)
    );

    max_comparator_block max_comparator_block_1 (
	.IPRA(IPRA),
	.IPRB(IPRB),
	.IPRC(IPRC),
	.IPRD(IPRD),
	.IPRE(IPRE),
	.IPRF(IPRF),
	.IPRG(IPRG),
	.IPRH(IPRH),
	.IPRI(IPRI),
	.IPRJ(IPRJ),
	.IPRK(IPRK),
	.IPRL(IPRL),
	.IPRM(IPRM),
	.IPRN(IPRN),
	.max_priority(max_priority),
        //Output
	.IPR_EN(IPR_EN)
    );


    select_mode #(
        .LINE_WIDTH_FULL(240),
	.LINE_WIDTH_154 (154)
    ) select_mode_1 (
        .interrupt_activated(interrupt_activated),
	.INTM1(INTM1),
	.I_bit(I_bit),
	.IPR_EN(IPR_EN),
        .priority_selected(priority_selected)
    );

    priority_default_block priority_default_block_1 (
        .priority_selected (priority_selected ),
        .interrupt_accepted(interrupt_accepted)	
    );

    interrupt_request_output interrupt_request_output_1 (
        .clk(clk                                   ),
        .EXR(EXR                                   ),
        .max_priority(max_priority                 ),
	.interrupt_accepted(interrupt_accepted     ),
	.NMI_req(NMI_req                           ),
	.INTM0(INTM0                               ),
	.INTM1(INTM1                               ),
	.rst_n(rst_n                               ),
	.interrupt_request(interrupt_request_signal)	
    );
    
    encoder_256_8 encoder_256_8_1 (
	.interrupt_accepted(interrupt_accepted),
	.sel_enc           (sel_enc           )	
    );

    mux_256_1 mux_256_1_1 (
        .sel_enc(sel_enc),
	.out(out_mux_256)	
    );
    assign out_mux_M0    = INTM0   ? 8'h0 : out_mux_256;
    assign vector_number = NMI_req ? 8'h7 : out_mux_M0 ;
endmodule : priority_determination

