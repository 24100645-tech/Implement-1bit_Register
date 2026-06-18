`timescale 1ns/1ps
module REG1_TB;
  //Input
  reg D, C, L, nP, nR;

  //Output of design described in architecture model
  wire Q_ARCH, Qbar_ARCH;
  
  //Output of design described in behaviour model
  wire Q_BEH, Qbar_BEH;
  
  wire two_model_out_equal;
  reg check_enable;
  
  assign two_model_out_equal = (Q_ARCH == Q_BEH);

  REG1_ARCH_MODEL reg1_arch_inst(.Q(Q_ARCH), .Qbar(Qbar_ARCH), .C(C), 
                  .L(L), .D(D), .nP(nP), .nR(nR));
  
  REG1_BEH_MODEL  reg1_beh_inst (.Q(Q_BEH), .Qbar(Qbar_BEH), .C(C), 
                  .L(L), .D(D), .nP(nP), .nR(nR));
  
  initial begin
    C = 1'b1;  // Initialize the clock to 1 (high)
  end

  // Always block to toggle the clock signal with the specified period
  always begin
    #5 C = ~C;  // Toggle clock every SYS_CLK_HALF_PERIOD time units
  end
  
  initial begin
    nP=1; nR=1; D=0; L=0; check_enable = 0;
    // Preset
    #1  D=0; L=0; nP=0; nR=1;
    #1; check_enable = 1;
    // Hold
    #1  D=0; L=0; nP=1; nR=1;
    #1;
    // Normal operation
    #7 D=0; L=1; nP=1; nR=1;
    #5;
    #5 D=1; L=1; nP=1; nR=1;
    #5;
    // Reset
    #1 D=1; L=1; nP=1; nR=0;
    #1;
    // Normal operation
    #9 D=1; L=1; nP=1; nR=1;
    #1;
    #10 D=0; L=0; nP=1; nR=1;
    
    #10;
    $stop;
  end
  
  //Whenever A or B or CI change, test will fail if corresponding outputs of designs in both models are not identical
  always @(nP or nR or C or D or L) begin
    #0.01; assert (~check_enable | two_model_out_equal) else $display ("Test Failed");
  end
  
  initial begin
    $dumpfile("dump.vcd"); 
    $dumpvars;
  end

endmodule