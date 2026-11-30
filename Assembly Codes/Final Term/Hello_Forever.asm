.MODEL SMALL
.STACK 100H
.DATA
     msg DB 13,10, 'HELLO WORLD $'

.CODE
MAIN PROC
    
    MOV AX, @DATA
    MOV DS, AX

    ;Prints Hello World forever
PRINT_HELLO:
    MOV AH, 09H
    LEA DX, msg
    INT 21H

    JMP PRINT_HELLO
    
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN