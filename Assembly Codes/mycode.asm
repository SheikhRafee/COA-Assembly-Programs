.model small ; memory model and memory size (small)upto 64KB
.stack 100h ; stack memory SIZE (100h = 256 bytes). stores temporarily registers values and return addresses 

.DATA
; variable declaration, messages etc.

VAR DB "HELLO WORLD!$"  ; $ -> message ends



.CODE
; code segment, actual instruction for the code start here

MAIN PROC
; write the codes here

    MOV AX, @DATA ; initialize DATA segment
    MOV DS, AX    ; DS -> Data Segment
    
    ;Display Message
    MOV AH, 09H ; 09H is the function number for displaying a $-terminated string. Selects it, does not print anything yet 
    LEA DX, VAR ; LEA -> Load Effective Address, put the location of the messsage into DX
    INT 21H     ; INT -> Interrupt
    
    MOV AH,4CH  ; 4CH -> function to ending the program
    INT 21H
    
MAIN ENDP
END MAIN
    

    
    
