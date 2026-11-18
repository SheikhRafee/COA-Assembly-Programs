.MODEL SMALL
.STACK 100H
.DATA
     first DB ?
     second DB ?
     third DB ?
     
     msg DB 'ENTER THREE INITIALS: $'
     newline DB 13, 10, '$'
     
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ;Dsiplay msg
    MOV AH, 09H
    LEA DX, msg
    INT 21H
    
    ;read 1st
    MOV AH, 01H
    INT 21H
    MOV first, AL
    
    ;read 2nd
    MOV AH, 01H
    INT 21H
    MOV second, AL
    
    ;read 3rd
    MOV AH, 01H
    INT 21H
    MOV third, AL
    
    ;new line
    MOV AH, 09H
    LEA DX, newline
    INT 21H
    
    ;printing 3rd
    MOV DL, third
    MOV AH, 02H
    INT 21H
    
    ;new line
    MOV AH, 09H
    LEA DX, newline
    INT 21H
    
    ;printing 2nd
    MOV DL, second
    MOV AH, 02H
    INT 21H
    
    ;new line
    MOV AH, 09H
    LEA DX, newline
    INT 21H
    
    ;printing 1st
    MOV DL, first
    MOV AH, 02H
    INT 21H
    
    ;exit
    MOV AH, 4CH
    INT 21H
    
MAIN ENDP
END MAIN
    
    
    
     
  
    