class i_mon extends uvm_monitor;
    `uvm_component_utils(i_mon)

    function new(string name = "i_mon", uvm_component parent);
        super.new(name, parent);
        `uvm_info("I_MON", "Constructor", UVM_NONE);
    endfunction

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction
endclass
