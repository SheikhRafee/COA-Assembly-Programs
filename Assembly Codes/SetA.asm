.MODEL SMALL
.STACK 100H
.DATA
    first DB ?
    second DB ?
    third DB ?
    forth DB ?
    
    msgInput DB 'Enter four Uppercase Letters: $'
    msgOutput DB 13, 10, 'Output: $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ;Display msgInput
    MOV AH, 09H
    LEA DX, msgInput
    INT 21H
    
    ;Read and Convert first letter
    MOV AH, 01H
    INT 21H
    ADD AL, 20H ; convert to lowercase
    MOV first, AL
    
    ;Read and Convert 2nd letter
    MOV AH, 01H
    INT 21H
    ADD AL, 20H ; convert to lowercase
    MOV second, AL
    
    ;Read and Convert 3rd letter
    MOV AH, 01H
    INT 21H
    ADD AL, 20H ; convert to lowercase
    MOV third, AL
    
    ;Read and Convert 4th letter
    MOV AH, 01H
    INT 21H
    ADD AL, 20H ; convert to lowercase
    MOV forth, AL
    
    MOV AH, 09H
    LEA DX, msgOutput
    INT 21H
    
    JMP PRINT_CHAR1

PRINT_7:    
    MOV DL, '7'
    MOV AH, 02H
    INT 21H
    
    JMP PRINT_CHAR2
    

PRINT_CHAR1:    
    MOV DL, forth
    MOV AH, 02H
    INT 21H
    
    MOV DL, third
    MOV AH, 02H
    INT 21H
           
    JMP PRINT_7
    
PRINT_CHAR2:
    
    MOV DL, second
    MOV AH, 02H
    INT 21H
    
    MOV DL, first
    MOV AH, 02H
    INT 21H    
    
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
    
    