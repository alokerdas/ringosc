module tb;

supply0 gnd;
supply1 pwr;
wire clock;
reg reset;
reg [3:0] fCtrl;
    
ringosc osc (.vdd(pwr), .vss(gnd), .rst(reset), .fReg(fCtrl), .clk(clock));
  
initial begin
//  clock = 0;
  $monitor($time," THE ANSWER IS = %b %b", clock, fCtrl);

  fCtrl = 15;
  reset = 0; #2 reset = 1; #43 reset = 0;
  #140 fCtrl = 14;
  #140 fCtrl = 8;
  #140 fCtrl = 15;
  #140 $finish;
end
`ifdef DUMP_VCD
  initial begin
    $dumpfile("osc.vcd");
    $dumpvars(0, tb);
  end
`endif

endmodule
