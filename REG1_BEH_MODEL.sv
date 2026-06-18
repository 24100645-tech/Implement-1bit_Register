//REG_BEH
module REG1_BEH_MODEL(
  input D, C, nP, nR, L,
  output reg Q,
  output Qbar
);
  always @ (posedge C or negedge nP or negedge nR) begin :reg1_beh
    if (~nP)
      Q <= 1'b1;
    else if (~nR)
      Q <= 1'b0;
    else if (L) //load enable =1 thif Q luu gia tri D con bang 0 giu nguyen gia tri
      Q <= D;
  end
  not not_gate (Qbar, Q);
  
endmodule