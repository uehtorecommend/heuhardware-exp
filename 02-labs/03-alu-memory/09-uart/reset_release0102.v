`timescale 1ns/1ps

module reset_release0102(input clk,reset,output rst);
(* preserve *) reg [1:0] sync;
always @(posedge clk or posedge reset)
 if(reset)sync<=2'b11;else sync<={sync[0],1'b0};
assign rst=sync[1];
endmodule
