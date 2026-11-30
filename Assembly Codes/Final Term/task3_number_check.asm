.MODEL SMALL
.STACK 100H
.DATA
     prompt DB 13, 10,  'Enter a Number: $'
     msgPos DB 13, 10, 'Positive $'
     msgNeg DB 13, 10, 'Negative $'
     NL DB 13, 10, '$'
     num DB ?

.CODE
MAIN PROC
    
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    ;Reading first character
    MOV AH, 01H
    INT 21H ; AL now holds the character's ASCII code
    MOV BL, AL

    CMP BL, '-' ; Is the first character a minus sign?
    JE READ_NEGATIVE ; If yes, jump to read the digit after '-'

    ;if the 1st character is digit(postive)
    SUB BL, '0'
    MOV num, BL
    JMP CHECK_NUMBER

READ_NEGATIVE:
    MOV AH, 01H
    INT 21H
    SUB AL, '0' ; '3' becomes 3
    NEG AL ; 3 to -3
    MOV num, AL

CHECK_NUMBER:
    MOV AL, num
    CMP AL, 0
    JL PRINT_NEGATIVE
    JG PRINT_POSITIVE

PRINT_POSITIVE:
    MOV AH, 09H 
    LEA DX, msgPos
    INT 21H 
    JMP EXIT

PRINT_NEGATIVE:
    MOV AH, 09H 
    LEA DX, msgNeg
    INT 21H 
    JMP EXIT
    
EXIT:    
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN