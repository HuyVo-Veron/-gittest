module max_priority_block(
    input  logic [0:15]  IRQ_req,
    input  logic [223:0] internal_interrupt,
    input  logic [15:0]  IPRA,
    input  logic [15:0]  IPRB,
    input  logic [15:0]  IPRC,
    input  logic [15:0]  IPRD,
    input  logic [15:0]  IPRE,
    input  logic [15:0]  IPRF,
    input  logic [15:0]  IPRG,
    input  logic [15:0]  IPRH,
    input  logic [15:0]  IPRI,
    input  logic [15:0]  IPRJ,
    input  logic [15:0]  IPRK,
    input  logic [15:0]  IPRL,
    input  logic [15:0]  IPRM,
    input  logic [15:0]  IPRN,
    // Output Declaration
    output logic [2:0]   max_priority
);
    logic [2:0] interrupt_selected [55:0];
  
    //=================== Group IPRA ================== 
    assign interrupt_selected[0]  = IRQ_req[0]                  ? IPRA[14:12] : 3'b0;
    assign interrupt_selected[1]  = IRQ_req[1]                  ? IPRA[10:8]  : 3'b0;
    assign interrupt_selected[2]  = IRQ_req[2]                  ? IPRA[6:4]   : 3'b0;
    assign interrupt_selected[3]  = IRQ_req[3]                  ? IPRA[2:0]   : 3'b0;
   
    //=================== Group IPRB ================== 
    assign interrupt_selected[4]  = IRQ_req[4]                  ? IPRB[14:12] : 3'b0;
    assign interrupt_selected[5]  = IRQ_req[5]                  ? IPRB[10:8]  : 3'b0;
    assign interrupt_selected[6]  = IRQ_req[6]                  ? IPRB[6:4]   : 3'b0;
    assign interrupt_selected[7]  = IRQ_req[7]                  ? IPRB[2:0]   : 3'b0;
  
    //=================== Group IPRC ================== 
    assign interrupt_selected[8]  = IRQ_req[8]                  ? IPRC[14:12] : 3'b0;
    assign interrupt_selected[9]  = IRQ_req[9]                  ? IPRC[10:8]  : 3'b0;
    assign interrupt_selected[10] = IRQ_req[10]                 ? IPRC[6:4]   : 3'b0;
    assign interrupt_selected[11] = IRQ_req[11]                 ? IPRC[2:0]   : 3'b0;
    
    //=================== Group IPRD ================== 
    assign interrupt_selected[12] = IRQ_req[12]                 ? IPRD[14:12] : 3'b0;
    assign interrupt_selected[13] = IRQ_req[13]                 ? IPRD[10:8]  : 3'b0;
    assign interrupt_selected[14] = IRQ_req[14]                 ? IPRD[6:4]   : 3'b0;
    assign interrupt_selected[15] = IRQ_req[15]                 ? IPRD[2:0]   : 3'b0;
    
    //=================== Group IPRE ================== 
    assign interrupt_selected[16] = internal_interrupt[223]     ? IPRE[14:12] : 3'b0; 
    assign interrupt_selected[17] = internal_interrupt[222]     ? IPRE[10:8]  : 3'b0; 
    assign interrupt_selected[18] = internal_interrupt[221]     ? IPRE[6:4]   : 3'b0;
    assign interrupt_selected[19] = internal_interrupt[220]     ? IPRE[2:0]   : 3'b0; 
    
    //=================== Group IPRF ================== 
    assign interrupt_selected[20] = |internal_interrupt[219:218] ? IPRF[14:12] : 3'b0; 
    assign interrupt_selected[21] = |internal_interrupt[217:216] ? IPRF[10:8]  : 3'b0;
    assign interrupt_selected[22] = |internal_interrupt[215:208] ? IPRF[6:4]   : 3'b0; 
    assign interrupt_selected[23] = |internal_interrupt[207:204] ? IPRF[2:0]   : 3'b0; 
    
    //=================== Group IPRG ================== 
    assign interrupt_selected[24] = |internal_interrupt[203:200] ? IPRG[14:12] : 3'b0;
    assign interrupt_selected[25] = |internal_interrupt[199:192] ? IPRG[10:8]  : 3'b0; 
    assign interrupt_selected[26] = |internal_interrupt[191:188] ? IPRG[6:4]   : 3'b0; 
    assign interrupt_selected[27] = |internal_interrupt[187:184] ? IPRG[2:0]   : 3'b0;
    
    //=================== Group IPRH ================== 
    assign interrupt_selected[28] = |internal_interrupt[183:180] ? IPRH[14:12] : 3'b0; 
    assign interrupt_selected[29] = |internal_interrupt[179:176] ? IPRH[10:8]  : 3'b0;
    assign interrupt_selected[30] = |internal_interrupt[175:172] ? IPRH[6:4]   : 3'b0; 
    assign interrupt_selected[31] = internal_interrupt[171]      ? IPRH[2:0]   : 3'b0;
    
    //=================== Group IPRI ================== 
    assign interrupt_selected[32] = internal_interrupt[170]      ? IPRI[14:12] : 3'b0; 
    assign interrupt_selected[33] = internal_interrupt[169]      ? IPRI[10:8]  : 3'b0; 
    assign interrupt_selected[34] = internal_interrupt[168]      ? IPRI[6:4]   : 3'b0;
    assign interrupt_selected[35] = |internal_interrupt[167:164] ? IPRI[2:0]   : 3'b0; 
    
    //=================== Group IPRJ ================== 
    assign interrupt_selected[36] = |internal_interrupt[163:160] ? IPRJ[14:12] : 3'b0; 
    assign interrupt_selected[37] = |internal_interrupt[159:156] ? IPRJ[10:8]  : 3'b0;
    assign interrupt_selected[38] = |internal_interrupt[155:152] ? IPRJ[6:4]   : 3'b0; 
    assign interrupt_selected[39] = |internal_interrupt[151:148] ? IPRJ[2:0]   : 3'b0; 
    
    //=================== Group IPRK ================== 
    assign interrupt_selected[40] = |internal_interrupt[147:144] ? IPRK[14:12] : 3'b0;
    assign interrupt_selected[41] = |internal_interrupt[143:140] ? IPRK[10:8]  : 3'b0;
    assign interrupt_selected[42] = |internal_interrupt[139:136] ? IPRK[6:4]   : 3'b0;
    assign interrupt_selected[43] = |internal_interrupt[135:131] ? IPRK[2:0]   : 3'b0;
    
    //=================== Group IPRL ================== 
    assign interrupt_selected[44] = |internal_interrupt[130:127] ? IPRL[14:12] : 3'b0; 
    assign interrupt_selected[45] = |internal_interrupt[126:122] ? IPRL[10:8]  : 3'b0; 
    assign interrupt_selected[46] = |internal_interrupt[121:117] ? IPRL[6:4]   : 3'b0;
    assign interrupt_selected[47] = |internal_interrupt[116:113] ? IPRL[2:0]   : 3'b0; 
    
    //=================== Group IPRM ================== 
    assign interrupt_selected[48] = |internal_interrupt[112:109] ? IPRM[14:12] : 3'b0; 
    assign interrupt_selected[49] = |internal_interrupt[108:105] ? IPRM[10:8]  : 3'b0;
    assign interrupt_selected[50] = |internal_interrupt[104:102] ? IPRM[6:4]   : 3'b0; 
    assign interrupt_selected[51] = |internal_interrupt[101:100] ? IPRM[2:0]   : 3'b0; 
    
    //=================== Group IPRN ================== 
    assign interrupt_selected[52] = |internal_interrupt[99:97]   ? IPRN[14:12] : 3'b0;
    assign interrupt_selected[53] = |internal_interrupt[96:93]   ? IPRN[10:8]  : 3'b0; 
    assign interrupt_selected[54] = |internal_interrupt[92:89]   ? IPRN[6:4]   : 3'b0; 
    assign interrupt_selected[55] = |internal_interrupt[88:85]   ? IPRN[2:0]   : 3'b0;
  
    logic [2:0] r1 [27:0];
    genvar i;
    generate 
        for(i = 0; i < 28; i++) begin : round1
	    assign r1[i] = (interrupt_selected[2*i] > interrupt_selected[2*i+1]) ? interrupt_selected[2*i] : interrupt_selected[2*i+1];
	end
    endgenerate

    logic [2:0] r2 [13:0];
    generate
        for(i = 0; i < 14; i++) begin : round2
	    assign r2[i] = (r1[2*i] > r1[2*i+1]) ? r1[2*i] : r1[2*i+1];
	end
    endgenerate

    logic [2:0] r3 [6:0];
    generate
        for(i = 0; i < 7; i++) begin : round3
	    assign r3[i] = (r2[2*i] > r2[2*i+1]) ? r2[2*i] : r2[2*i+1];
	end
    endgenerate

    logic [2:0] r4 [3:0];
    generate
        for(i = 0; i < 3; i++) begin : round4
	    assign r4[i] = (r3[2*i] > r3[2*i+1]) ? r3[2*i] : r3[2*i+1];
	end
    endgenerate
    assign r4[3] = r3[6];

    logic [2:0] r5 [1:0];
    generate
        for(i = 0; i < 2; i++) begin : round5
	    assign r5[i] = (r4[2*i] > r4[2*i+1]) ? r4[2*i] : r4[2*i+1];
	end
    endgenerate

    assign max_priority = (r5[0] > r5[1]) ? r5[0] : r5[1];
endmodule : max_priority_block
