module posedge_detector(
  input  logic i_rst_n         ,   // Active-low reset
  input  logic i_clk           ,   // System clock
  input  logic i_sig_in        ,   // Input signal to detect rising edge on
  output logic o_posedge_detect    // Output: High for 1 cycle on rising edge of i_sig_in
);

  // Internal signals for edge detection
  logic tempQ1     ;                 // First stage: stores i_sig_in
  logic tempQ2     ;                 // Second stage: delayed tempQ1

  // First flip-flop: captures i_sig_in on i_clk
  param_d_ff # ( 
    .DATA_WIDTH(1),
    .SET_VALUE('0)  
  ) reg_hold_Q1 (
    .i_clk   (i_clk   ),
    .i_rst_n (i_rst_n ),
    .d       (i_sig_in),
    .q       (tempQ1  )
  );

  // Second flip-flop: delays tempQ1 to compare with Q1
  param_d_ff # ( 
    .DATA_WIDTH(1),
    .SET_VALUE('0)
  ) reg_main_Q2 (
    .i_clk   (i_clk  ),
    .i_rst_n (i_rst_n),
    .d       (tempQ1 ),
    .q       (tempQ2 )
  );

  // Detect rising edge of i_sig_in: (Q1 high && Q2 low)
  assign o_posedge_detect = tempQ1 & (!tempQ2);

endmodule : posedge_detector
