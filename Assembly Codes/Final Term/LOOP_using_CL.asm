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

    MOV AH, 01H 
    INT 21H 
    MOV char, AL 

    MOV AH, 09H 
    LEA DX, NL 
    INT 21H 

    MOV CL, 50 ; counter = 50

PRINT_LOOP:
    MOV AH, 02H 
    MOV DL, char
    INT 21H 

    DEC CL ; CL = CL - 1
    JNZ PRINT_LOOP ; if CL is not 0, print again

    MOV AH, 4CH 
    INT 21H 

MAIN ENDP
END MAIN