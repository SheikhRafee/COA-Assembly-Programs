.MODEL SMALL
.STACK 100H
.DATA
    
    num1 DB 5
    num2 DB 5
    
    sum DB ?
    diff DB ?
    pro DB ?
    divi DB ?
    
    msg1 DB 'Number 1 = 5 $'
    msg2 DB 0DH, 0AH, 'Number 2 = 5 $'
    msgADD DB 0DH, 0AH, 'Summation = $'
    msgSUB DB 0DH, 0AH, 'Subtraction = $'
    msgMUL DB 0DH, 0AH, 'Multiplication = $'
    msgDIV DB 0DH, 0AH, 'Division = $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ;Addition
    MOV AL, num1
    ADD AL, num2
    MOV sum, AL
    
    ;subtraction
    MOV AL, num1
    SUB AL, num2
    MOV diff, AL
    
    ;multi
    MOV AL, num1
    MUL num2
    MOV pro, AL
    
    ;Division
    MOV AL, num1
    MOV AH, 0
    DIV num2
    MOV divi, AL
    
    ;display msg1, msg2
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
    ;display add
    MOV AH, 09H
    LEA DX, msgADD
    INT 21H
    
    MOV AX, 0
    ADD AL, sum
    MOV BL, 10
    DIV BL
    MOV BH, AH
    
    ;print tens digit
    MOV DL, AL
    ADD DL, 30H
    MOV AH, 02H
    INT 21H
    
    ;print ones digit
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H
    
    ;display sub
    MOV AH, 09H
    LEA DX, msgSUB
    INT 21H
    
    MOV AL, diff
    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    ;display mul
    MOV AH, 09H
    LEA DX, msgMUL
    INT 21H
    
    MOV AX, 0
    ADD AL, pro
    MOV BL, 10
    DIV BL
    MOV BH, AH
    
    ;print tens digit
    MOV DL, AL
    ADD DL, 30H
    MOV AH, 02H
    INT 21H
    
    ;print ones digit
    MOV DL, BH
    ADD DL, 30H
    MOV AH, 02H
    INT 21H
    
    ;display division
    MOV AH, 09H
    LEA DX, msgDIV
    INT 21H
    
    MOV AL, divi
    ADD AL, 30H
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
    
    
    