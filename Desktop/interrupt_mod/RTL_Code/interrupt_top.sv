module interrupt_top #(	
    parameter ADDR_WIDTH   = 32,
    parameter DATA_WIDTH   = 32,
    parameter STRB_WIDTH   = DATA_WIDTH / 8,
    parameter PARITY_WIDTH = (DATA_WIDTH > ADDR_WIDTH) ? DATA_WIDTH/8 : ADDR_WIDTH/8,
    parameter UPPER_DEPTH  = 32'h0009_FFFF,
    parameter LOWER_DEPTH  = 32'h0009_0000,
    parameter WAIT_CYCLE   = 2 
)(
  //---------------------------------------------------------//
  //                INPUT DECLARATION FIELD                  //
  //---------------------------------------------------------//
  //APB_slave interface
  //input
  input  logic                    PCLK     ,   // APB clock signal
  input  logic                    PRESETn  ,   // Active-low reset signal
  input  logic                    PSEL     ,   // Slave select signal
  input  logic                    PENABLE  ,   // Enable signal for APB transaction (n cycle)
  input  logic                    PWRITE   ,   // Write enable signal (1: Write, 0: Read)
  input  logic [ADDR_WIDTH-1:0]   PADDR    ,   // Address sent to slave
  input  logic [DATA_WIDTH-1:0]   PWDATA   ,   // Data sent to slave for write
  input  logic [STRB_WIDTH-1:0]   PSTRB    ,   // Write strobe bit from master for PWDATA
  input  logic                    PSTRBCHK ,   // Parity bit from master for PSTRB
  input  logic [PARITY_WIDTH-1:0] PADDRCHK ,   // Parity bit from master for PADDR
  input  logic [PARITY_WIDTH-1:0] PWDATACHK,   // Parity bit from master for PWDATA
   
  //// Output declaration
  output logic                    PREADY   ,   // Slave ready signal
  output logic                    PSLVERR  ,   // Slave error signal
  output logic [DATA_WIDTH-1:0]   PRDATA   ,   // Read data from slave
  output logic [PARITY_WIDTH-1:0] PRDATACHK,   // Parity bit from slave for PRDATA

  // Register input signals
  input logic         DTC_activate,
  input logic         Disel,
  input logic         interrupt_exception_handling,

  // Control bit from PC
  input logic         I_bit ,
  input logic [2:0]   EXR   ,

  // Interrupt input signals
  input logic         NMI     ,
  input logic [15:0]  IRQn_A  ,
  input logic [15:0]  IRQn_B  ,
  input logic [223:0] internal_interrupt,
  //---------------------------------------------------------//
  //               OUTPUTT DECLARATION FIELD                 //
  //---------------------------------------------------------//
  // Interrupt request to CPU
  output logic        interrupt_request,
  output logic [7:0]  vector_number    

  // Data from reg to bus  
);
    logic clk;
    logic rst_n;
    logic [DATA_WIDTH-1:0] datain;
    logic [DATA_WIDTH-1:0] data_out;
    logic [DATA_WIDTH-1:0] addr;
    logic [19:0] addr_dec;
    //Register INTCR
    logic [DATA_WIDTH-1:0] INTCR_dataout;

    //Register ISCRH
    logic [DATA_WIDTH-1:0] ISCRH_dataout;
    
    //Register ISCRL
    logic [DATA_WIDTH-1:0] ISCRL_dataout;
    
    //Register IER
    logic [DATA_WIDTH-1:0] IER_dataout;
    
    //Register IPRA-N
    logic [DATA_WIDTH-1:0] IPRA_dataout;
    logic [DATA_WIDTH-1:0] IPRB_dataout;
    logic [DATA_WIDTH-1:0] IPRC_dataout;
    logic [DATA_WIDTH-1:0] IPRD_dataout;
    logic [DATA_WIDTH-1:0] IPRE_dataout;
    logic [DATA_WIDTH-1:0] IPRF_dataout;
    logic [DATA_WIDTH-1:0] IPRG_dataout;
    logic [DATA_WIDTH-1:0] IPRH_dataout;
    logic [DATA_WIDTH-1:0] IPRI_dataout;
    logic [DATA_WIDTH-1:0] IPRJ_dataout;
    logic [DATA_WIDTH-1:0] IPRK_dataout;
    logic [DATA_WIDTH-1:0] IPRL_dataout;
    logic [DATA_WIDTH-1:0] IPRM_dataout;
    logic [DATA_WIDTH-1:0] IPRN_dataout;
    //Register ITSR
    logic [DATA_WIDTH-1:0] ITSR_dataout;

    //Register ISR
    logic [DATA_WIDTH-1:0] ISR_dataout;

    //NMI input unit
    logic	 NMI_req;

    //IRQ request
    logic [0:15] IRQ_req;


    enable_write enable_write_1 (
        .wren    (wren    ),
	.addr    (addr    ),
        .addr_dec(addr_dec)
    );

    interrupt_registers interrupt_reg (
        .clk(clk),
        .rst_n(rst_n),
        .addr_dec(addr_dec),
        .PWDATA(datain),
        .INTCR_dataout(INTCR_dataout), 
        .ISCRH_dataout(ISCRH_dataout),
        .ISCRL_dataout(ISCRL_dataout),
        .IER_dataout  (IER_dataout  ),
        .IPRA_dataout (IPRA_dataout ),
        .IPRB_dataout (IPRB_dataout ),
        .IPRC_dataout (IPRC_dataout ),
        .IPRD_dataout (IPRD_dataout ),
        .IPRE_dataout (IPRE_dataout ),
        .IPRF_dataout (IPRF_dataout ),
        .IPRG_dataout (IPRG_dataout ),
        .IPRH_dataout (IPRH_dataout ),
        .IPRI_dataout (IPRI_dataout ),
        .IPRJ_dataout (IPRJ_dataout ),
        .IPRK_dataout (IPRK_dataout ),
        .IPRL_dataout (IPRL_dataout ),
        .IPRM_dataout (IPRM_dataout ),
        .IPRN_dataout (IPRN_dataout ),
        .ITSR_dataout (ITSR_dataout ) 
	    );

    out_reg out_reg_1 (
	.PADDR(PADDR),
        .INTCR_dataout(INTCR_dataout), 
        .ISCRH_dataout(ISCRH_dataout),
        .ISCRL_dataout(ISCRL_dataout),
        .IER_dataout  (IER_dataout  ),
        .ISR_dataout  (ISR_dataout  ),
	.IPRA_dataout (IPRA_dataout ),
        .IPRB_dataout (IPRB_dataout ),
        .IPRC_dataout (IPRC_dataout ),
        .IPRD_dataout (IPRD_dataout ),
        .IPRE_dataout (IPRE_dataout ),
        .IPRF_dataout (IPRF_dataout ),
        .IPRG_dataout (IPRG_dataout ),
        .IPRH_dataout (IPRH_dataout ),
        .IPRI_dataout (IPRI_dataout ),
        .IPRJ_dataout (IPRJ_dataout ),
        .IPRK_dataout (IPRK_dataout ),
        .IPRL_dataout (IPRL_dataout ),
        .IPRM_dataout (IPRM_dataout ),
        .IPRN_dataout (IPRN_dataout ),
        .ITSR_dataout (ITSR_dataout ),
        .data_out     (data_out     )	
	    );
    apb_slave #(
	.ADDR_WIDTH  (ADDR_WIDTH  ), 
        .DATA_WIDTH  (DATA_WIDTH  ), 
        .STRB_WIDTH  (STRB_WIDTH  ), 
        .PARITY_WIDTH(PARITY_WIDTH), 
        .UPPER_DEPTH (UPPER_DEPTH ), 
        .LOWER_DEPTH (LOWER_DEPTH ), 
        .WAIT_CYCLE  (WAIT_CYCLE  ) 
    ) apb_interface (
	.PCLK     (PCLK     ),   
        .PRESETn  (PRESETn  ),
        .PSEL     (PSEL     ),
        .PENABLE  (PENABLE  ),
        .PWRITE   (PWRITE   ),
        .PADDR    (PADDR    ),
        .PWDATA   (PWDATA   ),
        .PSTRB    (PSTRB    ),
        .PSTRBCHK (PSTRBCHK ),
        .PADDRCHK (PADDRCHK ),
        .PWDATACHK(PWDATACHK),
        .PREADY   (PREADY   ),
        .PSLVERR  (PSLVERR  ),
        .PRDATA   (PRDATA   ),
        .PRDATACHK(PRDATACHK),
        .PADDR_ip   (addr),
        .PCLK_ip    (clk),
        .PRESETn_ip (rst_n),
        .PWDATA_ip  (datain),
        .write_en_ip(wren),
        .PRDATA_ip  (data_out)             
    );

    IRQn_input_unit IRQn_unit (
        .clk                         (clk                                       ),
	.rst_n                       (rst_n                                     ),
	.IER_dataout                 (IER_dataout[15:0]                         ),
	.ISCR_dataout                ({ISCRH_dataout[15:0], ISCRL_dataout[15:0]}),
        .IRQA                        (IRQn_A                                    ),
	.IRQB                        (IRQn_B                                    ),
	.ITSR_dataout                (ITSR_dataout[15:0]                        ),
	.Disel                       (Disel                                     ),
	.DTC_activate                (DTC_activate                              ),
	.datain                      (datain[15:0]                              ),
	.wren_ISR                    (addr_dec[4]                               ),
	.interrupt_exception_handling(interrupt_exception_handling              ),
	.ISR_dataout                 (ISR_dataout                               ),
	.IRQ_req                     (IRQ_req                                   )
    );
    
    NMI_input_unit NMI_input_unit_1 (
        .clk    (clk             ),
	.rst_n  (rst_n           ),
	.NMI    (NMI             ),
	.NMIEG  (INTCR_dataout[3]),
	.NMI_req(NMI_req         )
    );
   
    priority_determination priority_determination_1 (
        .clk       (clk                ),
	.rst_n     (rst_n              ),
	.EXR       (EXR                ),
	.INTM0     (INTCR_dataout[4]   ),
	.INTM1     (INTCR_dataout[5]   ),
	.NMI_req   (NMI_req            ),
	.I_bit     (I_bit              ),
        .IPRA(IPRA_dataout[15:0]), 
	.IPRB(IPRB_dataout[15:0]), 
	.IPRC(IPRC_dataout[15:0]), 
	.IPRD(IPRD_dataout[15:0]), 
	.IPRE(IPRE_dataout[15:0]), 
	.IPRF(IPRF_dataout[15:0]),
        .IPRG(IPRG_dataout[15:0]), 
	.IPRH(IPRH_dataout[15:0]), 
	.IPRI(IPRI_dataout[15:0]), 
	.IPRJ(IPRJ_dataout[15:0]), 
	.IPRK(IPRK_dataout[15:0]), 
	.IPRL(IPRL_dataout[15:0]),
        .IPRM(IPRM_dataout[15:0]), 
	.IPRN(IPRN_dataout[15:0]),
	.IRQ_req(IRQ_req),
	.internal_interrupt(internal_interrupt),
	.interrupt_request_signal(interrupt_request),
	.vector_number           (vector_number    )
    );


endmodule: interrupt_top

