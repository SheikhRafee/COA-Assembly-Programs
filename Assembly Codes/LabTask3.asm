.MODEL SMALL
.STACK 100H
.DATA
    
    msg1 DB 'First Message Printed $'
    msg2 DB 13, 10, 'Second Message Skipped $'
    msg3 DB 13, 10, 'Result: $'
    newline DB 13, 10, '$'
    
    result DB ?
    
.CODE
MAIN PROC
    
    MOV AX, @DATA
    MOV DS, AX
    
    ;print msg1
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    
    JMP L1
    
    ;print msg2
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
L1:
    MOV AL, 5
    ADD AL, 3
    SUB AL, 2
    INC AL
    MOV result, AL
    
    ;newline
    ;MOV AH, 09H
    ;LEA DX, newline
    ;INT 21H
    
    MOV AH, 09H
    LEA DX, msg3
    INT 21H
    
    ;printing result
    MOV AL, result
    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H
        
    ;exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN


     