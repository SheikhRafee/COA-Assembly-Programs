.MODEL SMALL
.STACK 100H
.DATA
    prompt DB 13, 10, 'Enter a character: $'
    char   DB ?
    msg DB 13, 10, 'Vowel $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 09H
    LEA DX, prompt
    INT 21H

    MOV AH, 01H
    INT 21H
    MOV char, AL

    MOV AL, char
    CMP AL, 'a'
    JE VOWEL

    CMP AL, 'e'
    JE VOWEL

    CMP AL, 'i'
    JE VOWEL

    CMP AL, 'o'
    JE VOWEL

    CMP AL, 'u'
    JE VOWEL

    JNE NOT_VOWEL

VOWEL:
    MOV AH, 09H
    LEA DX, msg
    INT 21H
    JMP END_IF

NOT_VOWEL:
    MOV DL, 'N'
    MOV AH, 02H
    INT 21H

END_IF:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN


    
    




