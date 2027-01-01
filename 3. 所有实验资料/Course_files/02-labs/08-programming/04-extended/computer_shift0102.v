`timescale 1ns/1ps

module computer_shift0102 #(parameter SHIFT=1)(
 input clk,rst,tick,continuous,step,swb,swa,input [7:0] d0,
 output [7:0] bus,output wire [7:0] led,output wire out_valid,
 output [7:0] pc,ar,output wire [7:0] ir,
 output [5:0] uaddr,exec_uaddr,output [23:0] word,output [3:0] t,
 output [7:0] r0,r1,r2,output wire fc,fz);
computer_core0102 #(.SHIFT(SHIFT)) core (
 .clk(clk),
 .rst(rst),
 .tick(tick),
 .continuous(continuous),
 .step(step),
 .swb(swb),
 .swa(swa),
 .d0(d0),
 .bus(bus),
 .led(led),
 .out_valid(out_valid),
 .pc(pc),
 .ar(ar),
 .ir(ir),
 .uaddr(uaddr),
 .exec_uaddr(exec_uaddr),
 .word(word),
 .t(t),
 .r0(r0),
 .r1(r1),
 .r2(r2),
 .fc(fc),
 .fz(fz)
);
endmodule
