module mux2_1 #(
  parameter DATA_WIDTH = 32
)(
  input  logic [DATA_WIDTH-1:0] in0,  // Input 0
  input  logic [DATA_WIDTH-1:0] in1,  // Input 1
  input  logic                  sel,  // Select signal
  output logic [DATA_WIDTH-1:0] out   // Output
);

  always_comb begin
    case (sel)
      1'b0   : out = in0;
      1'b1   : out = in1;
      default: out = '0 ;
    endcase
  end

endmodule : mux2_1
