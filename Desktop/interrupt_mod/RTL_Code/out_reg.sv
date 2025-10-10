module out_reg 
#(parameter ADDR_WIDTH = 32,
  parameter DATA_WIDTH = 32
)

(
  //Input logic
  input  logic [ADDR_WIDTH-1:0]  PADDR, 

  input  logic [DATA_WIDTH-1:0] INTCR_dataout,
  input  logic [DATA_WIDTH-1:0] ISCRH_dataout,
  input  logic [DATA_WIDTH-1:0] ISCRL_dataout,
  input  logic [DATA_WIDTH-1:0] IER_dataout,
  input  logic [DATA_WIDTH-1:0] ISR_dataout,
  input  logic [DATA_WIDTH-1:0] ITSR_dataout,

  input  logic [DATA_WIDTH-1:0] IPRA_dataout,
  input  logic [DATA_WIDTH-1:0] IPRB_dataout,
  input  logic [DATA_WIDTH-1:0] IPRC_dataout,
  input  logic [DATA_WIDTH-1:0] IPRD_dataout,
  input  logic [DATA_WIDTH-1:0] IPRE_dataout,
  input  logic [DATA_WIDTH-1:0] IPRF_dataout,
  input  logic [DATA_WIDTH-1:0] IPRG_dataout,
  input  logic [DATA_WIDTH-1:0] IPRH_dataout,
  input  logic [DATA_WIDTH-1:0] IPRI_dataout,
  input  logic [DATA_WIDTH-1:0] IPRJ_dataout,
  input  logic [DATA_WIDTH-1:0] IPRK_dataout,
  input  logic [DATA_WIDTH-1:0] IPRL_dataout,
  input  logic [DATA_WIDTH-1:0] IPRM_dataout,
  input  logic [DATA_WIDTH-1:0] IPRN_dataout,
  

  //Output logic
  output logic [DATA_WIDTH-1:0] data_out
  

);
  
  localparam ADDR_BASE = 32'h0009_0000;
  
  //Encode the address
  always_comb begin 
    case (PADDR)
      ADDR_BASE + 8'h00: data_out = INTCR_dataout;
      ADDR_BASE + 8'h04: data_out = ISCRH_dataout;
      ADDR_BASE + 8'h08: data_out = ISCRL_dataout;
      ADDR_BASE + 8'h0C: data_out = IER_dataout;
      ADDR_BASE + 8'h10: data_out = ISR_dataout;
      ADDR_BASE + 8'h14: data_out = ITSR_dataout;
      ADDR_BASE + 8'h18: data_out = IPRA_dataout;
      ADDR_BASE + 8'h1C: data_out = IPRB_dataout;
      ADDR_BASE + 8'h20: data_out = IPRC_dataout;
      ADDR_BASE + 8'h24: data_out = IPRD_dataout;
      ADDR_BASE + 8'h28: data_out = IPRE_dataout;
      ADDR_BASE + 8'h2C: data_out = IPRF_dataout;
      ADDR_BASE + 8'h30: data_out = IPRG_dataout;
      ADDR_BASE + 8'h34: data_out = IPRH_dataout;
      ADDR_BASE + 8'h38: data_out = IPRI_dataout;
      ADDR_BASE + 8'h3C: data_out = IPRJ_dataout;
      ADDR_BASE + 8'h40: data_out = IPRK_dataout;
      ADDR_BASE + 8'h44: data_out = IPRL_dataout;
      ADDR_BASE + 8'h48: data_out = IPRM_dataout;
      ADDR_BASE + 8'h4C: data_out = IPRN_dataout;
      default:           data_out = 'b0; // or some safe default
    endcase
  end
endmodule


