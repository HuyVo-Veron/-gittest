module max_comparator_block (

  // Input declaration
  input  logic [15:0] IPRA,
  input  logic [15:0] IPRB,
  input  logic [15:0] IPRC,
  input  logic [15:0] IPRD,
  input  logic [15:0] IPRE,
  input  logic [15:0] IPRF,
  input  logic [15:0] IPRG,
  input  logic [15:0] IPRH,
  input  logic [15:0] IPRI,
  input  logic [15:0] IPRJ,
  input  logic [15:0] IPRK,
  input  logic [15:0] IPRL,
  input  logic [15:0] IPRM,
  input  logic [15:0] IPRN,
  input  logic [2:0] max_priority,
  output logic [153:0] IPR_EN

);

  //=================== Group IPRA ================== 
  assign IPR_EN[153]     = (IPRA[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[152]     = (IPRA[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[151]     = (IPRA[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[150]     = (IPRA[2:0]   == max_priority) ? 'b1 : 'b0; 
     
  //=================== Group IPRB ================== 
  assign IPR_EN[149]     = (IPRB[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[148]     = (IPRB[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[147]     = (IPRB[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[146]     = (IPRB[2:0]   == max_priority) ? 'b1 : 'b0;
                    
  //=================== Group IPRC ================== 
  assign IPR_EN[145]     = (IPRC[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[144]     = (IPRC[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[143]     = (IPRC[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[142]     = (IPRC[2:0]   == max_priority) ? 'b1 : 'b0;
                    
  //=================== Group IPRD ================== 
  assign IPR_EN[141]     = (IPRD[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[140]     = (IPRD[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[139]     = (IPRD[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[138]     = (IPRD[2:0]   == max_priority) ? 'b1 : 'b0;
                                           
  //=================== Group IPRE ================== 
  assign IPR_EN[137]     = (IPRE[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[136]     = (IPRE[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[135]     = (IPRE[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[134]     = (IPRE[2:0]   == max_priority) ? 'b1 : 'b0;
                    
  //=================== Group IPRF ================== 
  assign IPR_EN[133:132] = (IPRF[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[131:130] = (IPRF[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[129:122] = (IPRF[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[121:118] = (IPRF[2:0]   == max_priority) ? 'b1 : 'b0; 
                    
  //=================== Group IPRG ================== 
  assign IPR_EN[117:114] = (IPRG[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[113:106] = (IPRG[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[105:102] = (IPRG[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[101:98]  = (IPRG[2:0]   == max_priority) ? 'b1 : 'b0;
                    
  //=================== Group IPRH ================== 
  assign IPR_EN[97:94]   = (IPRH[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[93:90]   = (IPRH[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[89:86]   = (IPRH[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[85]      = (IPRH[2:0]   == max_priority) ? 'b1 : 'b0;
                    
  //=================== Group IPRI ================== 
  assign IPR_EN[84]      = (IPRI[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[83]      = (IPRI[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[82]      = (IPRI[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[81:78]   = (IPRI[2:0]   == max_priority) ? 'b1 : 'b0;
                                                     
  //=================== Group IPRJ ================== 
  assign IPR_EN[77:74]   = (IPRJ[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[73:70]   = (IPRJ[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[69:66]   = (IPRJ[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[65:62]   = (IPRJ[2:0]   == max_priority) ? 'b1 : 'b0; 
                    
  //=================== Group IPRK ================== 
  assign IPR_EN[61:58]   = (IPRK[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[57:54]   = (IPRK[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[53:50]   = (IPRK[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[49:45]   = (IPRK[2:0]   == max_priority) ? 'b1 : 'b0; 
                    
  //=================== Group IPRL ================== 
  assign IPR_EN[44:41]   = (IPRL[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[40:37]   = (IPRL[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[36:32]   = (IPRL[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[31:28]   = (IPRL[2:0]   == max_priority) ? 'b1 : 'b0;
                    
  //=================== Group IPRM ================== 
  assign IPR_EN[27:24]   = (IPRM[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[23:20]   = (IPRM[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[19:17]   = (IPRM[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[16:15]   = (IPRM[2:0]   == max_priority) ? 'b1 : 'b0;
                    
  //=================== Group IPRN ================== 
  assign IPR_EN[14:12]   = (IPRN[14:12] == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[11:8]    = (IPRN[10:8]  == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[7:4]     = (IPRN[6:4]   == max_priority) ? 'b1 : 'b0; 
  assign IPR_EN[3:0]     = (IPRN[2:0]   == max_priority) ? 'b1 : 'b0;

endmodule : max_comparator_block
