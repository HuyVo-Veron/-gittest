module wait_state_shift_reg #(
  parameter WAIT_CYCLE = 2
)(
  input  logic                  PCLK        ,
  input  logic                  PRESETn     ,
  input  logic                  PENABLE     ,
  input  logic                  access      ,
  output logic                  access_check ,
  output logic                  pre_ready   ,
  output logic                  PREADY
);

 logic [WAIT_CYCLE-1:0] wait_counter;

 generate
  if(WAIT_CYCLE>1) begin: wait_state
   always_ff @(posedge PCLK or negedge PRESETn) begin
    if (!PRESETn) begin
      wait_counter <= '0;
    end else begin
      if (!PENABLE) begin
        wait_counter <= '0;
      end else begin
        wait_counter <= {wait_counter[WAIT_CYCLE-2:0], access};
		  end
    end
  end
  assign pre_ready    = wait_counter[WAIT_CYCLE - 2]&access;
  assign PREADY       = wait_counter[WAIT_CYCLE - 1];
  assign access_check = wait_counter[0];
 end
  else begin
   always_ff @(posedge PCLK or negedge PRESETn) begin
    if (!PRESETn) begin
      wait_counter <= '0;
    end else begin
      if (!PENABLE) begin
        wait_counter <= '0;
      end else begin
        wait_counter <= access;
		  end
    end
  end
  assign pre_ready    = access;
  assign PREADY       = wait_counter;
  assign access_check = wait_counter;
 end
endgenerate
    

//  assign access_check =  (WAIT_CYCLE>1)? wait_counter[0] : 1'b0;
//  assign PREADY       =  wait_counter[WAIT_CYCLE - 1];
//  assign pre_ready    =  (WAIT_CYCLE>1)? wait_counter[WAIT_CYCLE - 2]: access;


endmodule : wait_state_shift_reg
