module apb_slave #(
  parameter ADDR_WIDTH = 32 ,
  parameter DATA_WIDTH = 32 ,
  parameter STRB_WIDTH = DATA_WIDTH / 8,
  parameter DEPTH      = 16,
  parameter WAIT_CYCLE = 0

)(
  // Input declaration
  input  logic                    PCLK                    ,    // APB clock signal
  input  logic                    PRESETn                 ,    // Active-low reset signal
  input  logic                    PSEL                    ,    // Slave select signal
  input  logic                    PENABLE                 ,    // Enable signal for APB transaction (n cycle)
  input  logic                    PWRITE                  ,    // Write enable signal (1: Write, 0: Read)
  input  logic [ADDR_WIDTH-1:0]   PADDR                   ,    // Address sent to slave
  input  logic [DATA_WIDTH-1:0]   PWDATA                  ,    // Data sent to slave for write
  input  logic [STRB_WIDTH-1:0]   PSTRB                   ,    // Write strobe bit from master for PWDATA
  input  logic                    PSTRBCHK                ,    // Parity bit from master for PSTRB
  input  logic [ADDR_WIDTH/8-1:0] PADDRCHK                ,    // Parity bit from master for PADDR
  input  logic [DATA_WIDTH/8-1:0] PWDATACHK               ,    // Parity bit from master for PWDATA
   
  // Output declaration
  output logic                    PREADY                  ,    // Slave ready signal
  output logic                    PSLVERR                 ,    // Slave error signal
  output logic [DATA_WIDTH-1:0]   PRDATA                  ,    // Read data from slave
  output logic [DATA_WIDTH/8-1:0] PRDATACHK                    // Parity bit from slave for PRDATA
);

  // Internal signals
  genvar                    i                   ;
  // Parity internal logics for parity check from master to slave
  logic [DATA_WIDTH/8-1:0]  paddr_parity_bit      ;
  logic [DATA_WIDTH/8-1:0]  paddr_parity_reg      ;
  logic [DATA_WIDTH/8-1:0]  paddr_parity_internal ;
  logic [DATA_WIDTH/8-1:0]  PADDRCHK_mas          ;
  logic [DATA_WIDTH/8-1:0]  PWDATACHK_mas         ;
  logic [DATA_WIDTH/8-1:0]  pwdata_parity_bit     ;
  logic                     pwdata_parity_en_reg  ; 
  logic [DATA_WIDTH/8-1:0]  pwdata_parity_reg     ;
  logic [DATA_WIDTH/8-1:0]  pwdata_parity_check   ;
  logic [DATA_WIDTH/8-1:0]  pwdata_parity_internal;
  logic                     pstrb_parity_bit      ;
  logic                     pstrb_parity_reg      ;
  logic                     pstrb_parity_internal ;

  // Internal logics for apb slave
  logic                     paritychk_bit           ;
  logic                     access                  ;
  logic                     access_check            ;
  logic                     ram_en                  ;
  logic                     pre_ready               ;
  logic [STRB_WIDTH-1:0]    pstrb_byte_mask         ;
  logic [DATA_WIDTH-1:0]    pwdata_hold             ;
  logic                     addr_error              ;
  logic                     access_timing_error     ;
  logic [DATA_WIDTH/8-1:0]  PARITYCHK               ;
  logic                     pslverr_logic           ;
  logic [DATA_WIDTH-1:0]    prdata_reg              ;
  logic [DATA_WIDTH-1:0]    prdata_hold             ;

  // Parity internal logics for parity check from slave to master
  logic [DATA_WIDTH/8-1:0]  prdata_parity_bit   ;
  logic [DATA_WIDTH/8-1:0]  prdata_parity_reg   ;
  logic                     prdata_parity_en_reg;

  //============================================================
  //              MASTER TO SLAVE PARITY CHECK                 
  //============================================================

  // APB slave parity check from source to slave for PADDR

  generate
    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_paddr_parity
      assign paddr_parity_bit[i] = ~(^PADDR[i*8 +: 8]);
    end
  endgenerate

  param_d_ff_en #(
    .DATA_WIDTH(DATA_WIDTH/8),
    .SET_VALUE('0)
  ) slv_paddr_parity_check_register (
    .i_clk  (PCLK            ),
    .i_rst_n(PRESETn         ),
    .i_en   (PSEL            ), // Enable condition = (PSEL == 1'b1)
    .d      (paddr_parity_bit),
    .q      (paddr_parity_reg)
  );
  param_d_ff_en #(
    .DATA_WIDTH(DATA_WIDTH/8),
    .SET_VALUE('0)
  ) mas_paddr_parity_check_register (
    .i_clk  (PCLK        ),
    .i_rst_n(PRESETn     ),
    .i_en   (PSEL        ), // Enable condition = (PSEL == 1'b1)
    .d      (PADDRCHK    ),
    .q      (PADDRCHK_mas)
  );
  generate 
    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_paddr_parity_internal
      assign paddr_parity_internal[i] = paddr_parity_reg[i] ^ PADDRCHK_mas[i];
    end
  endgenerate

  // APB slave parity check from source to slave for PWDATA
  generate
    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_pwdata_parity
      assign pwdata_parity_bit[i] = ~(^PWDATA[i*8 +: 8]);
    end
  endgenerate

  assign pwdata_parity_en_reg = PSEL & PWRITE;
  param_d_ff_en #(
    .DATA_WIDTH(DATA_WIDTH/8),
    .SET_VALUE('0)
  ) slv_pwdata_parity_check_register (
    .i_clk  (PCLK                ),
    .i_rst_n(PRESETn             ),
    .i_en   (pwdata_parity_en_reg), // Enable condition = PSEL & PWRITE
    .d      (pwdata_parity_bit   ),
    .q      (pwdata_parity_reg   )
  );
  param_d_ff_en #(
    .DATA_WIDTH(DATA_WIDTH/8),
    .SET_VALUE('0)
  ) mas_pwdata_parity_check_register (
    .i_clk  (PCLK                ),
    .i_rst_n(PRESETn             ),
    .i_en   (pwdata_parity_en_reg), // Enable condition = PSEL & PWRITE
    .d      (PWDATACHK           ),
    .q      (PWDATACHK_mas       )
  );

  generate 
    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_pwdata_parity_internal
      assign pwdata_parity_check[i] = pwdata_parity_reg[i] ^ PWDATACHK_mas[i];
    end
  endgenerate

  assign pwdata_parity_internal = pwdata_parity_check&{DATA_WIDTH/8{pwdata_parity_en_reg}};
  // APB slave parity check from source to slave for PSTRB

  param_d_ff_en #(
    .DATA_WIDTH(1),
    .SET_VALUE('0)
  ) apb_pstrb_parity_check_register (
    .i_clk  (PCLK                ),
    .i_rst_n(PRESETn             ),
    .i_en   (pwdata_parity_en_reg), // Enable condition = PSEL & PWRITE
    .d      (pstrb_parity_bit    ),
    .q      (pstrb_parity_reg    )
  );
  assign pstrb_parity_bit = ~(^PSTRB);
  assign pstrb_parity_internal =(pstrb_parity_reg ^ PSTRBCHK)&pwdata_parity_en_reg;

  //============================================================
  //       APB SLAVE COMBINATIONAL AND SEQUENTIAL LOGICS       
  //============================================================

  // Byte_masking logic to select between read data and write data based on byte mask
  assign pstrb_byte_mask = PSTRB & {4{PWRITE}}; // Apply PWRITE to PSTRB for byte masking
  apb_slave_byte_masking #(
    .DATA_WIDTH(DATA_WIDTH),              
    .STRB_WIDTH(STRB_WIDTH)
  ) byte_masking_block(
    .pstrb_byte_mask(pstrb_byte_mask),
    .apb_write_data (PWDATA         ),
    .PRDATA         (prdata_reg     ),
    .PWDATA         (pwdata_hold    )
  );

  // Wait n state using shift register for delay n clock cycle
  assign access = PSEL & PENABLE;
  generate
    if(WAIT_CYCLE>=1) begin: gen_wait_statee
  wait_state_shift_reg #(
    .WAIT_CYCLE(WAIT_CYCLE)
  ) wait_logic (
    .PCLK         (PCLK        ),
    .PRESETn      (PRESETn     ),
    .PENABLE      (PENABLE     ),
    .access       (access      ),
    .access_check (access_check),
    .pre_ready    (pre_ready   ),
    .PREADY       (PREADY      )
  );
   end
    else begin
     assign  PREADY    = access;
     assign  pre_ready = PSEL;
    end
  endgenerate

  // RAM block to store data for read/write access
  generate
    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_parity_check
      assign PARITYCHK[i] = paddr_parity_internal[i] | pwdata_parity_internal[i];
    end
  endgenerate

  // Align check 
  assign align_check  =~(PADDR[0]|PADDR[1]);
  
  // Parity check for PADDR and PWDATA
  assign paritychk_bit = |PARITYCHK;
  assign ram_en = PWRITE & access & !addr_error & align_check;
  apb_slave_ram #(
    .ADDR_WIDTH(ADDR_WIDTH),
    .DATA_WIDTH(DATA_WIDTH),
    .DEPTH     (DEPTH     )
  ) ram_inst (
    .PCLK   (PCLK       ),
    .ram_en (ram_en     ),
    .PRESETn(PRESETn    ),
    .PADDR  (PADDR      ),
    .PWDATA (pwdata_hold),
    .PRDATA (prdata_reg )
  );

  // Register to reduce long timing path for PRDATA
   param_d_ff_en #(
     .DATA_WIDTH(DATA_WIDTH),
     .SET_VALUE('0)
   ) prdata_register (
     .i_clk  (PCLK             ),
     .i_rst_n(PRESETn          ),
     .i_en   (!PWRITE&pre_ready), // Enable condition = PREADY
     .d      (prdata_reg       ),
     .q      (prdata_hold      )
   );

  assign PRDATA = align_check&&!addr_error? prdata_hold : '0;
   
  // Error response logic
  assign addr_error           = (PADDR[ADDR_WIDTH-3:0] >= DEPTH);

  generate
  if(WAIT_CYCLE>=1) begin: access_error_block
    logic access_timing_error_hold;
    logic addr_error_hold;
    logic pslverr_hold;
   assign access_timing_error  =  access_check  & !access;
   param_d_ff_en #(
     .DATA_WIDTH(1),
     .SET_VALUE('0)
   ) access_timing_hold_reg (
     .i_clk  (PCLK                    ),
     .i_rst_n(PRESETn                 ),
     .i_en   (!PREADY                 ),
     .d      (access_timing_error     ),
     .q      (access_timing_error_hold)
   );

   param_d_ff #(
     .DATA_WIDTH(1),
     .SET_VALUE('0)
   ) addr_error_hold_reg (
     .i_clk  (PCLK            ),
     .i_rst_n(PRESETn         ),
     .d      (addr_error      ),
     .q      (addr_error_hold )
   );
   assign pslverr_logic = access_timing_error_hold |
                          addr_error_hold          | 
                          paritychk_bit            | 
                          pstrb_parity_internal    |
                          !align_check;

   param_d_ff_en #(
    .DATA_WIDTH(1),
    .SET_VALUE('0)
  ) pslverr_hold_reg (
    .i_clk  (PCLK         ),
    .i_rst_n(PRESETn      ),
    .i_en   (access       ),
    .d      (pslverr_logic),
    .q      (pslverr_hold )
  );
  assign PSLVERR = PREADY & pslverr_hold;
  end
  else begin
   assign pslverr_logic =  addr_error           |
                           paritychk_bit        |
                           pstrb_parity_internal|
                           !align_check;

   assign PSLVERR = PREADY & pslverr_logic;
  end
  endgenerate

  //============================================================
  //              SLAVE TO MASTER PARITY CHECK                 
  //============================================================

// APB slave parity check from slave to master for PRDATA
  generate
    for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin : gen_prdata_parity
      assign prdata_parity_bit[i] = ~(^prdata_reg[i*8 +: 8]);
    end
  endgenerate

  assign prdata_parity_en_reg = (!PWRITE);
  param_d_ff_en #(
    .DATA_WIDTH(DATA_WIDTH/8),
    .SET_VALUE('0)
  ) apb_prdata_parity_check_register (
    .i_clk  (PCLK                   ),
    .i_rst_n(PRESETn                ),
    .i_en   (prdata_parity_en_reg   ), // At Setup or Access state PSEL = 1'b1
    .d      (prdata_parity_bit      ),
    .q      (prdata_parity_reg      )
  );

  assign PRDATACHK = prdata_parity_reg&{DATA_WIDTH{PREADY}}&{DATA_WIDTH{access}};

endmodule : apb_slave
