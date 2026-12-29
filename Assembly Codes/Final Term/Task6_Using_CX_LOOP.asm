.MODEL SMALL
.STACK 100H 
.DATA
    msg DB 13, 10, 'Enter a character: $'
    char DB ?
    NL DB 13, 10, '$'

.CODE
MAIN PROC
    MOV AX, @DATA 
    MOV DS, AX

    MOV AH, 09H 
    LEA DX, msg
    INT 21H 

    ;input a character
    MOV AH, 01H 
    INT 21H 
    MOV char, AL

    MOV AH, 09H 
    LEA DX, NL 
    INT 21H 

    MOV CX, 50 ; count register, for repeating 50 times

PRINT_LOOP:
    MOV AH, 02H 
    MOV DL, char
    INT 21H 

    LOOP PRINT_LOOP ; CX = CX - 1, Jump if CX is not 0

    MOV AH, 4CH
    INT 21H 

MAIN ENDP
END MAIN