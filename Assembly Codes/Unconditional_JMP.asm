.MODEL SMALL
.STACK 100H
.DATA
    
    msg1 DB 0DH, 0AH, '1. HELLO WORLD! $'
    msg2 DB 0DH, 0AH, '2. HELLO WORLD! $'
    msg3 DB 0DH, 0AH, '3. HELLO WORLD! $'
    msg4 DB 0DH, 0AH, '4. HELLO WORLD! $'
    msg5 DB 0DH, 0AH, '5. HELLO WORLD! $'

.CODE
MAIN PROC
    
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 09H
    LEA DX, msg1
    INT 21H
    
    JMP L1:
    
    MOV AH, 09H
    LEA DX, msg2
    INT 21H

L2:    
    MOV AH, 09H
    LEA DX, msg3
    INT 21H
    
    JMP END
    
    MOV AH, 09H
    LEA DX, msg4
    INT 21H

L1:    
    MOV AH, 09H
    LEA DX, msg5
    INT 21H
    
    JMP L2:

END:    
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN