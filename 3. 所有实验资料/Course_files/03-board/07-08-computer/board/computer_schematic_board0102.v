`timescale 1ns/1ps
module computer_schematic_board0102(input CLK1,STEP,RST1,SWB,SWA,input [7:0] d0,output [7:0] bus,PC,I,uaddr);
wire [5:0] address;assign uaddr={2'b00,address};
computer0102 core(.CLK1(CLK1),.STEP(STEP),.RST1(RST1),.SWB(SWB),.SWA(SWA),.d0(d0),.bus(bus),.PC(PC),.I(I),.uaddr(address));
endmodule
