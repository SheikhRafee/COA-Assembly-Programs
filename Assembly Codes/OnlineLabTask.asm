.MODEL SMALL
.STACK 100H
.DATA
    
    num1 DB 5
    num2 DB 3
    num3 DB 2
    
    sum DB ?
    negative DB ?
    result DB ?
    
    msg1 DB 'First Number: 5 $'
    msg2 DB 13, 10, 'Second Number: 3 $'
    msg3 DB 13, 10, 'Third Number: 2 $'
    msg4 DB 13, 10, 'Sum of First Two: $'
    msg5 DB 13, 10, 'Negative of Third: $'
    msg6 DB 13, 10, 'Final Result: $'
    

.CODE 
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    JMP L0_MSG

L1_SUM:    
    ;Add 1st two
    MOV AL, num1
    ADD AL, num2
    MOV sum, AL
    
    MOV AH, 09H
    LEA DX, msg4
    INT 21H
    
    MOV AL, sum
    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    JMP L2_NEG
    
L2_NEG:    
    ;NEG
    MOV AL, num3
    NEG AL
    MOV negative, AL
    
    MOV AH, 09H
    LEA DX, msg5
    INT 21H
    
    MOV AL, negative
    NEG AL
    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    JMP L3_FINAL
    
L3_FINAL:    
    ;Final Result
    MOV AL, sum
    MOV BL, negative
    ADD AL, BL
    MOV result, AL
    
    MOV AH, 09H
    LEA DX, msg6
    INT 21H
    
    MOV AL, result
    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    JMP END

L0_MSG:    
    ;Printing msg1, msg2, msg3
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
    MOV AH, 09H
    LEA DX, msg3
    INT 21H
    
    JMP L1_SUM
    
END:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
    

    
    
    
    
    
    
        
