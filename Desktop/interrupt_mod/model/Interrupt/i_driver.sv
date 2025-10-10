class i_drv extends uvm_driver;
    `uvm_component_utils(i_drv)

    function new(string name = "i_drv", uvm_component parent);
        super.new(name, parent);
        `uvm_info("I_DRV", "Constructor", UVM_NONE);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction
endclass
