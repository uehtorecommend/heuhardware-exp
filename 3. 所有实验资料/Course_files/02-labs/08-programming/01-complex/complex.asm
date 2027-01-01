IN
STA x
ADD x
ADD x
ADD nine
STA result
OUT result
ADD x
STA result
OUT result
ADD nine
STA result
OUT result
halt: JMP halt
.ORG 0x40
x: .BYTE 0
nine: .BYTE 9
result: .BYTE 0
