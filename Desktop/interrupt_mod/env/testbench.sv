`timescale 1ns/1ps
`include "uvm_macros.svh"
`include "apb_m_pkg.sv"
`include "apb_m_interface.sv"
`include "interupt_if.sv"
module testbench;

    import uvm_pkg::*;
    import apb_m_pkg::*;

    logic PCLK				      ;    
  // Register input signals
	 logic         DTC_activate;
 	 logic         Disel;
 	 logic         interrupt_exception_handling;

 	 logic         I_bit ;
 	 logic [2:0]   EXR   ;

 	 logic         NMI     ;
 	 logic [15:0]  IRQn_A  ;
 	 logic [15:0]  IRQn_B  ;
 	 logic [223:0] internal_interrupt;

  	 logic        interrupt_request;
  	 logic [7:0]  vector_number    ;




    initial begin
        $display("Clock generation started at time %0t", $time);
        PCLK = 1'b0;
        // #1;
        $display("Clock initialized to %b at time %0t", PCLK, $time);
        forever begin
            #5;
            PCLK = ~PCLK;
        end
    end

    apb_if #(.ADDR_WIDTH(32), .DATA_WIDTH(32)) apb_if_inst(.PCLK(PCLK));
	 interupt_if i_if();

    // Initialize interface signals
    initial begin
        apb_if_inst.PRESETn = 1'b1; // Start with reset deasserted
        #1; // Small delay to ensure proper initialization
/////TEST///////
//	#30000;
	IRQn_A = 16'h0001;
	IRQn_B = 16'h0000;
    end

  interrupt_top #(
    .ADDR_WIDTH  (32),
    .DATA_WIDTH  (32),
    .STRB_WIDTH  (4),
    .PARITY_WIDTH(4),
    .UPPER_DEPTH (32'h0009_FFFF),
    .LOWER_DEPTH (32'h0009_0000),
    .WAIT_CYCLE  (0) 
  ) dut (
    .PCLK                      (PCLK), 
    .PRESETn                   (apb_if_inst.PRESETn),
    .PSEL                      (apb_if_inst.PSEL),
    .PENABLE                   (apb_if_inst.PENABLE),
    .PWRITE                    (apb_if_inst.PWRITE),
    .PADDR                     (apb_if_inst.PADDR),
    .PWDATA                    (apb_if_inst.PWDATA),
    .PSTRB                      (apb_if_inst.PSTRB),
    .PSTRBCHK                  (apb_if_inst.PSTRBCHK), 
    .PADDRCHK                  (apb_if_inst.PADDRCHK),
    .PWDATACHK                 (apb_if_inst.PWDATACHK),
    .PREADY                    (apb_if_inst.PREADY),
    .PSLVERR                   (apb_if_inst.PSLVERR),
    .PRDATA                    (apb_if_inst.PRDATA),
    .PRDATACHK                 (apb_if_inst.PRDATACHK),
    .*
 );
    initial begin
        uvm_config_db #(virtual apb_if)::set(null, "uvm_test_top", "vif", apb_if_inst);
        $display("Testbench: Starting UVM test at time %0t", $time);
        run_test();
    end
    
    
    
    // // Simulation timeout
    // initial begin
    //     #5000;
    //     $display("Testbench: Simulation timeout at time %0t", $time);
    //     $finish();
    // end

endmodule
