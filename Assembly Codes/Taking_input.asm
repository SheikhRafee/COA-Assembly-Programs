.MODEL SMALL
.STACK 100H
.DATA
    num DB ?
    msgInput DB 'Enter a digit (0 - 9): $'
    msgOutput DB 13, 10, 'You entered: $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ;dispay input message
    MOV AH, 09H
    LEA DX, msgInput
    INT 21H
    
    ;Read an character from keyboard
    MOV AH, 01H
    INT 21H
    
    ;Convert ASCII digit to a number and save it
    SUB AL, 30H
    MOV num, AL
    
    ;Display the output message on a new line
    MOV AH, 09H
    LEA DX, msgOutput
    INT 21H
    
    ;convert the saved number to ASCII and print it
    MOV DL, num
    ADD DL, 30H
    MOV AH, 02H
    INT 21H
    
    ;exit
    MOV AH, 4CH
    INT 21H
    
MAIN ENDP
END MAIN