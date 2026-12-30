IN
RR
STA temp
OUT temp
RRC
STA temp
OUT temp
RL
STA temp
OUT temp
RLC
STA temp
OUT temp
ADD addend
STA temp
OUT temp
RRC
STA temp
OUT temp
halt: JMP halt
.ORG 0x40
temp: .BYTE 0
addend: .BYTE 0x7F
