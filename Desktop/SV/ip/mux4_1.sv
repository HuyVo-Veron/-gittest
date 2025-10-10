module mux4_1 #(
  parameter DATA_WIDTH = 32 
)(
  input  logic [DATA_WIDTH-1:0] in0,   // Input 0
  input  logic [DATA_WIDTH-1:0] in1,   // Input 1
  input  logic [DATA_WIDTH-1:0] in2,   // Input 2
  input  logic [DATA_WIDTH-1:0] in3,   // Input 3
  input  logic [1:0]       sel,   // 2-bit select signal
  output logic [DATA_WIDTH-1:0] out    // Output signal
);

  // Combinational logic to select one of the 4 inputs
  always_comb begin
    case (sel)
      2'b00:   out = in0;   // Select input 0
      2'b01:   out = in1;   // Select input 1
      2'b10:   out = in2;   // Select input 2
      2'b11:   out = in3;   // Select input 3
      default: out = '0 ;   // Default: drive output to 0
    endcase
  end

endmodule : mux4_1
