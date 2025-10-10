module low_level_detector(
  input  logic i_rst_n      ,   // Active-low reset
  input  logic i_clk        ,   // System clock
  input  logic i_sig_in     ,   // Input signal to detect rising edge on
  output logic o_low_detect     // Output: High on rising edge of i_sig_in
);
  // Internal signals for edge detection
  logic tempQ1      ;           // First stage: stores i_sig_in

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

  // Detect high level of i_sig_in: (Q1 high && Q2 high)
  assign o_low_detect =!(tempQ1 | i_sig_in);

endmodule : low_level_detector
