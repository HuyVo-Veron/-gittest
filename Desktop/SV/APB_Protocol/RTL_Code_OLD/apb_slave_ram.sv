module apb_slave_ram #(
  parameter ADDR_WIDTH = 32,
  parameter DATA_WIDTH = 32,
  parameter DEPTH      = 16
)(
  input  logic                  PCLK  ,
  input  logic                  ram_en,
  input  logic                  PRESETn, 
  input  logic [ADDR_WIDTH-1:0] PADDR ,
  input  logic [DATA_WIDTH-1:0] PWDATA,
  output logic [DATA_WIDTH-1:0] PRDATA
);

//logic [DEPTH-1:0]  ram_en_internal;
//logic [DATA_WIDTH-1:0]    data_o          [0:DEPTH-1];
//
//localparam ADDR0 = 1'h0;
//localparam ADDR1 = 1'h1;
//localparam ADDR2 = 1'h2;
//localparam ADDR3 = 1'h3;
//localparam ADDR4 = 1'h4;
//localparam ADDR5 = 1'h5;
//localparam ADDR6 = 1'h6;
//localparam ADDR7 = 1'h7;
//localparam ADDR8 = 1'h8;
//localparam ADDR9 = 1'h9;
//localparam ADDRA = 1'hA;
//localparam ADDRB = 1'hB;
//localparam ADDRC = 1'hC;
//localparam ADDRD = 1'hD;
//localparam ADDRE = 1'hE;
//localparam ADDRF = 1'hF;
//
//genvar i;
//
//generate
// for (i  = 0; i < DEPTH; i++) begin: addr_gen
//   assign ram_en_internal[i] = ram_en & (PADDR == 4'(i));
//    end
// endgenerate
//
//generate 
// for (i  = 0; i < DEPTH; i++) begin: gen_res
//   param_d_ff_en #(
//    .DATA_WIDTH(DATA_WIDTH),
//    .SET_VALUE('0)
//  ) ram (
//    .i_clk  (PCLK                ),
//    .i_rst_n(PRESETn             ),
//    .i_en   (ram_en_internal[i]  ),
//    .d      (PWDATA              ),
//    .q      (data_o[i]           )
//  );
//end
//endgenerate
//
//mux16_1 #(.DATA_WIDTH(32)
//) read_out (
//  .in0 (data_o[0 ]),
//  .in1 (data_o[1 ]),
//  .in2 (data_o[2 ]),
//  .in3 (data_o[3 ]),
//  .in4 (data_o[4 ]),
//  .in5 (data_o[5 ]),
//  .in6 (data_o[6 ]),
//  .in7 (data_o[7 ]),
//  .in8 (data_o[8 ]),
//  .in9 (data_o[9 ]),
//  .in10(data_o[10]),
//  .in11(data_o[11]),
//  .in12(data_o[12]),
//  .in13(data_o[13]),
//  .in14(data_o[14]),
//  .in15(data_o[15]),
//  .sel (PADDR),
//  .out (PRDATA    )
//); 
  logic [DATA_WIDTH-1:0] ram [0:DEPTH-1];
  logic [$clog2(DEPTH)-1:0] addr_internal;

  assign addr_internal = PADDR[31:2];

  always_ff @(posedge PCLK or negedge PRESETn) begin
    if(!PRESETn) begin
        for(int i = 0; i < DEPTH ; i++)
        begin
          ram[i] <= '0;
        end
    end else if(ram_en) begin
          ram[addr_internal] <= PWDATA;
        end
  end
 
  assign PRDATA = ram[addr_internal];

endmodule : apb_slave_ram

