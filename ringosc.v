`ifdef BEHAV
  `define DELAY #1
`else
  `define DELAY
`endif

module ringosc(vdd, vss, rst, fReg, clk);

inout vss, vdd;
input rst;
output clk;
reg loop;
input [3:0] fReg;
reg [3:0] intReg;
wire [33:0] stage;

always @ (posedge rst or posedge clk) begin
  if (rst) begin
    intReg <= 0;
  end else begin
    intReg <= fReg;
  end
end

assign stage[0] = rst ? 0 : loop;
assign clk = stage[0];
assign `DELAY stage[1] = ~ stage[0];
assign `DELAY stage[2] = ~ stage[1];
assign `DELAY stage[3] = ~ stage[2];
assign `DELAY stage[4] = ~ stage[3];
assign `DELAY stage[5] = ~ stage[4];
assign `DELAY stage[6] = ~ stage[5];
assign `DELAY stage[7] = ~ stage[6];
assign `DELAY stage[8] = ~ stage[7];
assign `DELAY stage[9] = ~ stage[8];
assign `DELAY stage[10] = ~ stage[9];
assign `DELAY stage[11] = ~ stage[10];
assign `DELAY stage[12] = ~ stage[11];
assign `DELAY stage[13] = ~ stage[12];
assign `DELAY stage[14] = ~ stage[13];
assign `DELAY stage[15] = ~ stage[14];
assign `DELAY stage[16] = ~ stage[15];
assign `DELAY stage[17] = ~ stage[16];
assign `DELAY stage[18] = ~ stage[17];
assign `DELAY stage[19] = ~ stage[18];
assign `DELAY stage[20] = ~ stage[19];
assign `DELAY stage[21] = ~ stage[20];
assign `DELAY stage[22] = ~ stage[21];
assign `DELAY stage[23] = ~ stage[22];
assign `DELAY stage[24] = ~ stage[23];
assign `DELAY stage[25] = ~ stage[24];
assign `DELAY stage[26] = ~ stage[25];
assign `DELAY stage[27] = ~ stage[26];
assign `DELAY stage[28] = ~ stage[27];
assign `DELAY stage[29] = ~ stage[28];
assign `DELAY stage[30] = ~ stage[29];
assign `DELAY stage[31] = ~ stage[30];
assign `DELAY stage[32] = ~ stage[31];
assign `DELAY stage[33] = ~ stage[32];

//assign loop = stage[5];
always @(*) begin
case (intReg)
  0: begin
    loop = stage[3];
  end
  1: begin
    loop = stage[5];
  end
  2: begin
    loop = stage[7];
  end
  3: begin
    loop = stage[9];
  end
  4: begin
    loop = stage[11];
  end
  5: begin
    loop = stage[13];
  end
  6: begin
    loop = stage[15];
  end
  7: begin
    loop = stage[17];
  end
  8: begin
    loop = stage[19];
  end
  9: begin
    loop = stage[21];
  end
  10: begin
    loop = stage[23];
  end
  11: begin
    loop = stage[25];
  end
  12: begin
    loop = stage[27];
  end
  13: begin
    loop = stage[29];
  end
  14: begin
    loop = stage[31];
  end
  15: begin
    loop = stage[33];
  end
endcase
end

endmodule
