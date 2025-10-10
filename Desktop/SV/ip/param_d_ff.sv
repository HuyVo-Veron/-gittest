module param_d_ff#(
  parameter int                    DATA_WIDTH = 3 ,
  parameter logic [DATA_WIDTH-1:0] SET_VALUE  = '1  //Optional parameter to set initial value on reset
)(
  input  logic                  i_clk  ,            // Global clock input (positive edge triggered)
  input  logic                  i_rst_n,            // Asynchronous active-low reset
  input  logic [DATA_WIDTH-1:0] d      ,            // Data in
  output logic [DATA_WIDTH-1:0] q                   // Data outout
);

  always_ff @(posedge i_clk or negedge i_rst_n) begin
    if(!i_rst_n) begin
      q <= SET_VALUE;
    end else begin
      q <= d      ;
    end
  end

endmodule : param_d_ff

