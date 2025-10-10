module mux_2_to_1 #(
  parameter DATA_WIDTH = 8            // Width of data inputs and output
) (
  input  logic [DATA_WIDTH-1:0] in0,   // Input 0
  input  logic [DATA_WIDTH-1:0] in1,   // Input 1
  input  logic             sel,   // Select signal
  output logic [DATA_WIDTH-1:0] out    // Output
);

  always_comb begin : mux_2_to_1
   case(sel)
     1'b0: out = in0; // If sel is 0, output in0
     1'b1: out = in1; // If sel is 1, output in1
     default: out = {DATA_WIDTH{1'b0}};
   endcase // Default case to avoid latches
  end

endmodule : mux_2_to_1

