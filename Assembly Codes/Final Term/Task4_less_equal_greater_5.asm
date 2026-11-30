.MODEL SMALL
.STACK 100H
.DATA
    prompt DB 'Enter a Number: $'
    msg1 DB 13, 10, 'Less than 5 $'
    msg2 DB 13, 10, 'Greater than 5 $'
    msg3 DB 13, 10, 'Equal to 5 $'
    num DB ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV CL, 5

    MOV AH, 09H 
    LEA DX, prompt
    INT 21H

    ;Reading num
    MOV AH, 01H 
    INT 21H 
    MOV BL, AL

    CMP BL, '-'
    JE NEGATIVE

    ;without NEGATIVE
    SUB BL, '0'
    MOV num, AL
    JMP CHECKING
    
NEGATIVE:
    MOV AH, 01H 
    INT 21H 
    SUB AL, '0'
    NEG AL
    MOV num, AL
    JMP CHECKING

CHECKING:
    CMP num, CL
    JL LESS_THAN
    JG GREATER_THAN
    JE EQUAL
    

LESS_THAN:
    MOV AH, 09H 
    LEA DX, msg1
    INT 21H
    JMP EXIT

GREATER_THAN:
    MOV AH, 09H 
    LEA DX, msg2
    INT 21H
    JMP EXIT

EQUAL:
    MOV AH, 09H 
    LEA DX, msg3
    INT 21H
    JMP EXIT

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
    

    
