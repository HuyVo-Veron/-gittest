module apb_master #(
  parameter ADDR_WIDTH = 32,
  parameter DATA_WIDTH = 32 ,
  parameter NUM_SLAVE  = 4
)(
  // Input declaration
  input  logic                                   PCLK                     ,    // APB clock signal
  input  logic                                   PRESETn                  ,    // Active-low reset signal
  input  logic [ADDR_WIDTH/8-1:0]                apb_paddr_parity_src_out ,    // Parity bit from source for apb_write_paddr
  input  logic [DATA_WIDTH/8-1:0]                write_data_parity_src_out,    // Parity bit from source for apb_write_data
  input  logic                                   pstrb_parity_src_out     ,    // Parity bit from source for PSTRB
  input  logic                                   transfer                 ,    // Initiates APB transfer when high
  input  logic                                   WRITE_READ               ,    // 1: Write, 0: Read operation
  input  logic [ADDR_WIDTH-1:0]                  apb_paddr                ,    // Address from master
  input  logic [DATA_WIDTH-1:0]                  apb_write_data           ,    // Data to be written to slave
  input  logic [DATA_WIDTH/8-1:0]                apb_pstrb                ,    // Byte write strobe (valid per byte)
  input  logic [DATA_WIDTH-1:0]                  PRDATA0                  ,    // Read data from all slaves
  input  logic [DATA_WIDTH-1:0]                  PRDATA1                  ,
  input  logic [DATA_WIDTH-1:0]                  PRDATA2                  ,
  input  logic [DATA_WIDTH-1:0]                  PRDATA3                  ,
  input  logic [NUM_SLAVE-1:0]                   PREADY                   ,    // Slave ready signal
  input  logic [NUM_SLAVE-1:0]                   PSLVERR                  ,    // Slave error signal
  input  logic [DATA_WIDTH/8-1:0]                PRDATACHK0               ,    // Parity bit from slave for PRDATA
  input  logic [DATA_WIDTH/8-1:0]                PRDATACHK1               ,
  input  logic [DATA_WIDTH/8-1:0]                PRDATACHK2               ,
  input  logic [DATA_WIDTH/8-1:0]                PRDATACHK3               ,
  // Output declaration
  output logic [ADDR_WIDTH/8-1:0]                apb_paddr_parity_chk     ,    // Parity check from source to master for apb_write_paddr
  output logic [DATA_WIDTH/8-1:0]                write_data_parity_chk    ,    // Parity check from source to master for apb_write_data
  output logic                                   pstrb_parity_chk         ,    // Parity check from source to master for PSTRB
  output logic                                   PENABLE                  ,    // Enable signal for APB transaction (n cycle)
  output wire  [DATA_WIDTH/8-1:0]                PSTRB                    ,    // Byte write strobe (valid per byte)
  output logic [NUM_SLAVE-1:0]                   PSEL                     ,    // One-hot slave select signal
  output logic [ADDR_WIDTH-1:0]                  PADDR                    ,    // Address sent to slave
  output wire  [DATA_WIDTH-1:0]                  PWDATA                   ,    // Data sent to slave for write
  output wire                                    PWRITE                   ,    // Write enable signal (1: Write, 0: Read)
  output logic [DATA_WIDTH-1:0]                  apb_read_data_out        ,    // Captured read data from slave
  output logic [DATA_WIDTH/8-1:0]                PADDRCHK                 ,    // Parity bit from master for PADDR
  output logic [DATA_WIDTH/8-1:0]                PWDATACHK                ,    // Parity bit from master for PWDATA
  output logic                                   PSTRBCHK                 ,    // Parity bit from master for PSTRB
  output logic [DATA_WIDTH/8-1:0]                prdata_parity_error            // Parity check from slave to master for PRDATA
 );

  // Local parameter
  localparam STRB_WIDTH = DATA_WIDTH / 8   ;
  localparam DEC_WIDTH  = $clog2(NUM_SLAVE);

  // Internal logics declaration
  genvar                        i                     ;
  // Parity internal logics for parity check from source to master
  logic [ADDR_WIDTH/8-1:0]      apb_paddr_parity_bit  ;
  logic [ADDR_WIDTH/8-1:0]      apb_paddr_parity_reg  ;
  logic [DATA_WIDTH/8-1:0]      write_data_parity_bit ;
  logic [DATA_WIDTH/8-1:0]      write_data_parity_reg ;
  logic                         pstrb_parity_bit      ;
  logic                         pstrb_parity_reg      ;

  // Internal logics for apb master 
  logic                         read_data_reg_en      ;
  logic                         PSELx_decoder_en      ;
  logic [DATA_WIDTH/8-1:0]      pwdata_parity_reg     ;
  logic                         PREADY_selected       ;
  logic                         PSLVERR_selected      ;
  logic [STRB_WIDTH-1:0]        pstrb_reg             ;
  logic [STRB_WIDTH-1:0]        pstrb_byte_mask       ;
  logic [DATA_WIDTH-1:0]        apb_write_data_reg    ;
  logic [DATA_WIDTH-1:0]        prdata_selected       ;
  logic [DATA_WIDTH/8-1:0]      PRDATACHK_selected    ;
  logic [$clog2(NUM_SLAVE)-1:0] slave_addr_range      ;
  logic [DATA_WIDTH-1:0]        pwdata_reg            ;
  logic [DATA_WIDTH-1:0]        read_data_reg         ;

  // Parity internal logics for parity check from master to slave
  logic                         paddr_parity_en_reg   ;
  logic [ADDR_WIDTH/8-1:0]      paddr_parity_chk      ;
  logic                         pwdata_parity_en_reg  ;
  logic [DATA_WIDTH/8-1:0]      pwdata_parity_chk     ;

  // Parity internal logics for parity check from slave to master
  logic [DATA_WIDTH/8-1:0]      prdata_parity_bit     ;
  logic [DATA_WIDTH/8-1:0]      prdata_parity_reg     ;
  logic [DATA_WIDTH/8-1:0]      prdata_parity_internal;

  // Internal enum logics declaration
  logic [1:0]                   fsm_state             ;

  //============================================================
  //              SOURCE TO MASTER PARITY CHECK                 
  //============================================================

  // APB master parity check from source to master for apb_paddr
  generate
    for (i = 0; i < ADDR_WIDTH/8; i = i + 1) begin : gen_write_paddr_parity
      assign apb_paddr_parity_bit[i] = ~(^apb_paddr[i*8 +: 8]);
    end
  endgenerate

  param_d_ff_en #(
    .DATA_WIDTH(ADDR_WIDTH/8),
    .SET_VALUE ('0)
  ) apb_write_paddr_parity_check_register (
    .i_clk  (PCLK                ),
    .i_rst_n(PRESETn             ),
    .i_en   (transfer            ), // Enable condition = (transfer == 1'b1)
    .d      (apb_paddr_parity_bit),
    .q      (apb_paddr_parity_reg)
  );
  assign apb_paddr_parity_chk = apb_paddr_parity_reg ^ apb_paddr_parity_src_out;

  // APB master parity check from source to master for apb_write_data
  generate
    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_write_data_parity
      assign write_data_parity_bit[i] = ~(^apb_write_data[i*8 +: 8]);
    end
  endgenerate

  param_d_ff_en #(
    .DATA_WIDTH(DATA_WIDTH/8),
    .SET_VALUE('0)
  ) apb_write_data_parity_check_register (
    .i_clk  (PCLK                 ),
    .i_rst_n(PRESETn              ),
    .i_en   (transfer             ), // Enable condition = (transfer == 1'b1)
    .d      (write_data_parity_bit),
    .q      (write_data_parity_reg)
  );
  assign  write_data_parity_chk = write_data_parity_reg ^ write_data_parity_src_out;

  // APB master parity check from source to master for PSTRB
  assign  pstrb_parity_chk = pstrb_parity_reg ^ pstrb_parity_src_out;

  //============================================================
  //       APB MASTER COMBINATIONAL AND SEQUENTIAL LOGICS       
  //============================================================
  
  // FSM
  apb_master_fsm FSM(
    .PCLK    (PCLK           ),  // APB clock
    .PRESETn (PRESETn        ),  // APB active-low reset
    .transfer(transfer       ),  // Transfer request from master
    .PREADY  (PREADY_selected),  // Ready signal from slave
    .state   (fsm_state      )   // Current FSM state
  );
  // PREADY select to FSM

  // Mux to select PREADY based on slave address range
  mux4_1 #(
    .DATA_WIDTH(1)
  ) PREADY_selected_mux (
    .in0 (PREADY[0]       ),
    .in1 (PREADY[1]       ),
    .in2 (PREADY[2]       ),
    .in3 (PREADY[3]       ),
    .sel (slave_addr_range),
    .out (PREADY_selected )
  );

  // PENABLE output logic
  assign PENABLE = fsm_state[1];

  // PSELx decoder for slave selection
  assign PSELx_decoder_en = fsm_state[0] | fsm_state[1]                     ;
  assign slave_addr_range = PADDR[ADDR_WIDTH-1:ADDR_WIDTH-$clog2(NUM_SLAVE)];
  decoder #(
    .N(DEC_WIDTH)
  ) slave_select_decoder (
    .in (slave_addr_range),
    .en (PSELx_decoder_en),
    .out(PSEL            )
  );


  assign PADDR  = apb_paddr;
  assign PWDATA = apb_write_data;
  assign PWRITE = WRITE_READ;
  assign PSTRB  = apb_pstrb&{DATA_WIDTH/8{PWRITE}};
  mux4_1 #(
    .DATA_WIDTH(DATA_WIDTH)
  ) prdata_selected_mux (
    .in0 (PRDATA0         ),
    .in1 (PRDATA1         ),
    .in2 (PRDATA2         ),
    .in3 (PRDATA3         ),
    .sel (slave_addr_range),
    .out (prdata_selected )
  );

  //Apb read data from master to source
  assign read_data_reg_en = !PWRITE;
  param_d_ff_en #(
    .DATA_WIDTH(DATA_WIDTH),
    .SET_VALUE('0)
  ) apb_read_data_out_register (
    .i_clk  (PCLK            ),
    .i_rst_n(PRESETn         ),
    .i_en   (read_data_reg_en),
    .d      (prdata_selected ),
    .q      (read_data_reg   )
  );
  

  mux4_1 #(
    .DATA_WIDTH(1)
  ) PSLVERR_selected_mux (
    .in0 (PSLVERR[0]      ),
    .in1 (PSLVERR[1]      ),
    .in2 (PSLVERR[2]      ),
    .in3 (PSLVERR[3]      ),
    .sel (slave_addr_range),
    .out (PSLVERR_selected)
  );

  assign apb_read_data_out = read_data_reg&{DATA_WIDTH{!PSLVERR_selected}};

  //============================================================
  //              MASTER TO SLAVE PARITY CHECK                 
  //============================================================

  // APB master parity check from master to slave for PADDR
//  generate
//    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_paddr_parity
//      assign paddr_parity_chk[i] = ~(^PADDR[i*8 +: 8]);
//    end
//  endgenerate
//
//  param_d_ff_en #(
//    .DATA_WIDTH(DATA_WIDTH/8),
//    .SET_VALUE('0)
//  ) apb_paddr_parity_check_register (
//    .i_clk  (PCLK            ),
//    .i_rst_n(PRESETn         ),
//    .i_en   (PSELx_decoder_en), // At Setup or Access state PSELx = 1'b1
//    .d      (paddr_parity_chk),
//    .q      (PADDRCHK        )
//  );
assign PADDRCHK = apb_paddr_parity_reg;
  // APB master parity check from master to slave for PWDATA
//  generate
//    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_pwdata_parity
//      assign pwdata_parity_chk[i] = ~(^PWDATA[i*8 +: 8]);
//    end
//  endgenerate
//
//  param_d_ff_en #(
//    .DATA_WIDTH(DATA_WIDTH/8),
//    .SET_VALUE('0)
//  ) apb_pwdata_parity_check_register (
//    .i_clk  (PCLK             ),
//    .i_rst_n(PRESETn          ),
//    .i_en   (PSELx_decoder_en ), // Enable condition = (PSELx == 1'b1) and PWRITE
//    .d    (pwdata_parity_chk),
//    .q    (pwdata_parity_reg)
//  );
assign PWDATACHK = write_data_parity_reg & {4{PWRITE}};
  
  // APB master parity check from master to slave for PSTRB

assign pstrb_parity_bit = ~(^PSTRB);
  param_d_ff_en #(
    .DATA_WIDTH(1),
    .SET_VALUE('0)
  ) apb_pstrb_parity_check_register (
    .i_clk  (PCLK            ),
    .i_rst_n(PRESETn         ),
    .i_en   (transfer        ), 
    .d      (pstrb_parity_bit),
    .q      (pstrb_parity_reg)
  );

  assign PSTRBCHK =  pstrb_parity_reg;
  //============================================================
  //              SLAVE TO MASTER PARITY CHECK                 
  //============================================================

  // APB master parity check from slave to master for PRDATA
  generate
    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_prdata_parity
      assign prdata_parity_bit[i] = ~(^prdata_selected[i*8 +: 8]);
    end
  endgenerate


  mux4_1 #(
    .DATA_WIDTH(DATA_WIDTH/8)
  ) prdata_parity_selected_mux (
    .in0 (PRDATACHK0          ),
    .in1 (PRDATACHK1          ),
    .in2 (PRDATACHK2          ),
    .in3 (PRDATACHK3          ),
    .sel (slave_addr_range    ),
    .out (PRDATACHK_selected  )
  );


  param_d_ff_en #(
    .DATA_WIDTH(DATA_WIDTH/8),
    .SET_VALUE('0)
  ) apb_prdata_parity_check_register (
    .i_clk  (PCLK             ),
    .i_rst_n(PRESETn          ),
    .i_en   (PREADY_selected  ), 
    .d      (prdata_parity_bit),
    .q      (prdata_parity_reg)
  );
  assign prdata_parity_error = prdata_parity_reg ^ PRDATACHK_selected;

endmodule: apb_master
