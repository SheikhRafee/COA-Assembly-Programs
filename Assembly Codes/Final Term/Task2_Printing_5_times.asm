.MODEL SMALL
.STACK 100H
.DATA
     count DB 0
     helloMsg DB 13,10, 'HELLO WORLD $'
     byeMsg DB 13, 10, 'Bye World $'

.CODE
MAIN PROC
    
    MOV AX, @DATA
    MOV DS, AX

PRINT_HELLO:
    MOV AH, 09H
    LEA DX, helloMsg
    INT 21H

    INC count ; count this print
    CMP count, 5 ; compares with 5
    JE PRINT_BYE ; After 5th print, Jumps to PRINT_BYE
    JMP PRINT_HELLO ; Otherwise, Print hello world again

PRINT_BYE:
    MOV AH, 09H
    LEA DX, byeMsg
    INT 21H
    
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN