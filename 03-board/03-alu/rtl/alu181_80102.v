`timescale 1ns/1ps

module alu181_80102(input [7:0] a,b,input [3:0] s,input m,cn,
 output reg [7:0] f,output carry,cn8,aeqb);
reg [8:0] sum;
reg [7:0] logic_f;
always @* begin
  case(s)
    0:logic_f=~a;      1:logic_f=~(a|b);
    2:logic_f=(~a)&b;  3:logic_f=0;
    4:logic_f=~(a&b);  5:logic_f=~b;
    6:logic_f=a^b;     7:logic_f=a&~b;
    8:logic_f=~a|b;    9:logic_f=~(a^b);
    10:logic_f=b;      11:logic_f=a&b;
    12:logic_f=8'hff;  13:logic_f=a|~b;
    14:logic_f=a|b;    15:logic_f=a;
    default:logic_f=8'hxx;
  endcase

  case(s)
    0:sum={1'b0,a};
    1:sum={1'b0,(a|b)};
    2:sum={1'b0,(a|~b)};
    3:sum=9'h0ff;
    4:sum={1'b0,a}+{1'b0,(a&~b)};
    5:sum={1'b0,(a|b)}+{1'b0,(a&~b)};
    6:sum={1'b0,a}+{1'b0,~b};
    7:sum={1'b0,(a&~b)}+9'h0ff;
    8:sum={1'b0,a}+{1'b0,(a&b)};
    9:sum={1'b0,a}+{1'b0,b};
    10:sum={1'b0,(a|~b)}+{1'b0,(a&b)};
    11:sum={1'b0,(a&b)}+9'h0ff;
    12:sum={1'b0,a}+{1'b0,a};
    13:sum={1'b0,(a|b)}+{1'b0,a};
    14:sum={1'b0,(a|~b)}+{1'b0,a};
    15:sum={1'b0,a}+9'h0ff;
    default:sum=9'hxxx;
  endcase
  sum=sum+{8'd0,~cn};
  f=m?logic_f:sum[7:0];
end
assign carry=(!m)&&sum[8];
assign cn8=~carry;
assign aeqb=(a==b);
endmodule
