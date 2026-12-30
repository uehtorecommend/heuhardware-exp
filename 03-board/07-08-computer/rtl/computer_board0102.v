`timescale 1ns/1ps

module computer_board0102 #(parameter SHIFT=0,CLOCK_HZ=50000000,TICK_HZ=2000)(
 input clk50,reset,continuous,step,swb,swa,show_result,input [7:0] d0,
 output [31:0] display);
localparam DIV=CLOCK_HZ/TICK_HZ;
reg [1:0] reset_sync;wire rst=reset_sync[1];
always @(posedge clk50 or posedge reset)
 if(reset)reset_sync<=3;else reset_sync<={reset_sync[0],1'b0};
reg [31:0] count;
(* keep *) wire tick;
assign tick=(count==DIV-1);
always @(posedge clk50 or posedge rst)
 if(rst)count<=0;else if(tick)count<=0;else count<=count+1'b1;
wire step_level,step_pulse,run_level,run_pulse;
button_filter0102 step_filter(clk50,rst,step,step_level,step_pulse);
button_filter0102 run_filter(clk50,rst,continuous,run_level,run_pulse);
reg [10:0] io_meta,io_sync;
always @(posedge clk50 or posedge rst)
 if(rst)begin io_meta<=0;io_sync<=0;end
 else begin io_meta<={swb,swa,show_result,d0};io_sync<=io_meta;end
(* keep *) wire [7:0] bus,led,pc,ar,ir,r0,r1,r2;
(* keep *) wire [5:0] uaddr,exec_uaddr;
(* keep *) wire [23:0] word;
(* keep *) wire [3:0] t;
(* keep *) wire out_valid,fc,fz;
computer_core0102 #(.SHIFT(SHIFT)) core(clk50,rst,tick,run_level,step_pulse,
 io_sync[10],io_sync[9],io_sync[7:0],bus,led,out_valid,pc,ar,ir,
 uaddr,exec_uaddr,word,t,r0,r1,r2,fc,fz);
assign display={io_sync[8]?led:bus,pc,ir,2'b00,uaddr};
endmodule
