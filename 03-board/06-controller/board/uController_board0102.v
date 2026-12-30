`timescale 1ns/1ps
module uController_board0102(input CLK1,S0,RST1,RST2,SWB,SWA,FC,FZ,input [5:0] I,output [7:0] uaddr,output [23:0] M);
wire [5:0] address;assign uaddr={2'b00,address};
uController0102 core(.CLK1(CLK1),.S0(S0),.RST1(RST1),.RST2(RST2),.SWB(SWB),.SWA(SWA),.FC(FC),.FZ(FZ),.I(I),.uaddr(address),.M(M));
endmodule
