.MODEL SMALL
.STACK 100H
.DATA
      msg DB 13, 10, 'Enter a Character: $'
      char DB ?
      count DB 50
      NL DB 13, 10, '$'
.CODE
MAIN PROC
    MOV AX, @DATA 
    MOV DS, AX

    MOV AH, 09H 
    LEA DX, msg
    INT 21h 

    ;reading a character
    MOV AH, 01H
    INT 21H
    MOV char, AL

    MOV AH, 09H 
    LEA DX, NL 
    INT 21H

PRINT_LOOP:
    MOV AH, 02H 
    MOV DL, char
    INT 21H

    DEC count
    JNZ PRINT_LOOP

EXIT:
    MOV AH, 4CH
    INT 21H 

MAIN ENDP
END MAIN
    
    