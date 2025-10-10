class i_agent extends uvm_agent;
    `uvm_component_utils(i_agent)

    // Components
    i_seqr seqr;
    i_drv drv;
    i_mon mon;

    // Constructor
    function new(string name = "i_agent", uvm_component parent);
        super.new(name, parent);
        `uvm_info("I_AGNT", "Constructor", UVM_NONE);
    endfunction

    // Build phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        //Always create monitor
        mon = i_mon::type_id::create("mon", this);
            drv = i_drv::type_id::create("drv", this);
            seqr = i_seqr::type_id::create("seqr", this);
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(), "Connect phase", UVM_NONE);
    endfunction
endclass
