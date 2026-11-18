.MODEL SMALL
.STACK 100H

.DATA
    
    msg1 DB 'Course: COA $'
    msg2 DB 0DH, 0AH, 'Topic: Assembly Langaage $'

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H
    
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
