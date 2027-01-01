`timescale 1ns/1ps

module counter80102(input clock,aclr,aload,input [7:0] data,output [7:0] q);
`ifdef ALTERA_RESERVED_QIS
lpm_counter #(.lpm_width(8),.lpm_direction("UP"),.lpm_type("LPM_COUNTER"))
  impl(.clock(clock),.aclr(aclr),.aload(aload),.data(data),.q(q),
       .clk_en(1'b1),.cnt_en(1'b1),.sclr(1'b0),.sload(1'b0),
       .sset(1'b0),.aset(1'b0),.updown(),.cin(1'b1));
`else
reg [7:0] value;
reg previous_clock=0;
always @(clock or aclr or aload or data) begin
  if(aclr) value=0;
  else if(aload) value=data;
  else if(clock && !previous_clock) value=value+8'd1;
  previous_clock=clock;
end
assign q=value;
`endif
endmodule
