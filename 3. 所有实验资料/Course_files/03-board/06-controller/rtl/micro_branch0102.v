`timescale 1ns/1ps

module micro_branch0102(input [3:0] p,input [7:0] ir,
 input swb,swa,fc,fz,output reg [5:0] mask);
always @* begin
 mask=0;
 if(p[0]) mask=mask|{2'b00,ir[7:4]};
 if(p[1]) mask=mask|{4'b0000,ir[3:2]};
 if(p[2]) mask=mask|{1'b0,(fc|fz),4'b0000};
 if(p[3]) mask=mask|{4'b0000,swb,swa};
end
endmodule
