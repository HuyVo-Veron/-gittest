class i_seqr extends uvm_sequencer;
    `uvm_component_utils(i_seqr)

    function new(string name = "i_seqr", uvm_component parent);
        super.new(name, parent);
        `uvm_info("I_SEQR", "Constructor", UVM_NONE);
    endfunction

    // Build phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
    endfunction
endclass
