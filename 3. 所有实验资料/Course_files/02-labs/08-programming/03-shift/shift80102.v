`timescale 1ns/1ps

module shift80102(input clk,rst,enable,m,c0,input [1:0] s,
 input [7:0] d,output reg [7:0] q,output reg cn);
always @(posedge clk or posedge rst) begin
 if(rst) begin q<=0;cn<=0;end
 else if(enable) case(s)
  2'b00:begin q<=q;cn<=cn;end
  2'b01:begin q<={q[6:0],m?c0:q[7]};cn<=q[7];end
  2'b10:begin q<={m?c0:q[0],q[7:1]};cn<=q[0];end
  2'b11:begin q<=d;cn<=0;end
 endcase
end
endmodule
