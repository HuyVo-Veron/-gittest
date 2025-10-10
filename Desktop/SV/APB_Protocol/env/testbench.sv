`timescale 1ns/1ps
`include "uvm_macros.svh"
`include "apb_m_pkg.sv"
`include "apb_m_interface.sv"
module testbench;

    import uvm_pkg::*;
    import apb_m_pkg::*;

    logic PCLK, PCLK_2, PCLK_8, PCLK_32, PCLK_64, PCLK_1024, PCLK_8192;

    // Clock generation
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

    // Initialize interface signals
    initial begin
        apb_if_inst.PRESETn = 1'b1; // Start with reset deasserted
        #1; // Small delay to ensure proper initialization
    end

  apb_slave #(
    .ADDR_WIDTH(32),
    .DATA_WIDTH(32),
    .STRB_WIDTH(4),
    .DEPTH     (16),
    .WAIT_CYCLE(3) 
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
    .PRDATACHK                 (apb_if_inst.PRDATACHK)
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
