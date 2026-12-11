;8051-greet.asm
;To execute it 
;save this as greet.asm 
;install edsim51 and open greet.asm
;click assemble and run
;It soon generate machine code and saves it in current greet.asm dir
;The raw machine (.HEX) also attached with this :)
;NOTE !!!
;-------------- [ CLR P2.2 ;This port is the (R/W) pin tied to GND] ---------------
     
         ORG 0000H
         SJMP MAIN
         ORG 000BH
         LJMP T0_INT
         ORG 0050H
MAIN:
         MOV IE,#10000010B
         MOV TMOD,#01H
         MOV R0,#00H
         ACALL INIT0
         ACALL DELAY
         ACALL DELAY

RPT:     MOV A,#28H
         ACALL CMDWRT
         ACALL DELAY
         INC R0
         CJNE R0,#03H,RPT
         
         MOV A,#0FH
         ACALL CMDWRT
         ACALL DELAY

         MOV A,#06H
         ACALL CMDWRT
         ACALL DELAY

         MOV A,#01H
         ACALL CMDWRT
         ACALL DELAY

         MOV A,#80H
         ACALL CMDWRT
         ACALL DELAY
        
         MOV DPTR,#MSG

LOOP:    CLR A
         MOVC A,@A+DPTR
         JZ STOP
         ACALL DATAWRT
         INC DPTR
         SJMP LOOP

STOP:    SJMP STOP

CMDWRT:

         MOV R2,A
         ANL A,#0F0H
         MOV P1,A
         CLR P2.3
         CLR P2.1 ;This port is the (R/W) pin tied to GND
         SETB P2.2
         ACALL DELAY
         CLR P2.2

         MOV A,R2
         SWAP A
         ANL A,#0F0H
         MOV P1,A
         CLR P2.3
         CLR P2.1
         SETB P2.2
         ACALL DELAY
         CLR P2.2
         RET

DATAWRT:
 
         MOV R2,A
         ANL A,#0F0H
         MOV P1,A
         SETB P2.3
         ;This port is the (R/W) pin tied to GND
         SETB P2.2
         ACALL DELAY
         CLR P2.2

         MOV A,R2
         SWAP A
         ANL A,#0F0H
         MOV P1,A
         SETB P2.3
         CLR P2.1
         SETB P2.2
         ACALL DELAY
         CLR P2.2
         RET

INIT0:   MOV TH0,#0F6H
         MOV TL0,#0C0H
         MOV R1,#1CH
         MOV R7,#00H
         RET

DELAY:   SETB TR0
T1:      CJNE R7,#01H,T1
         ACALL INIT0
         RET

T0_INT:  CLR TR0
         DJNZ R1,T0_LOAD
         MOV R7,#01H
         SJMP SKIP

T0_LOAD: MOV TH0,#0F6H
         MOV TL0,#0C0H
SKIP:    SETB TR0
         RETI

         ORG 0500H
MSG:     DB 'H','E','L','L','O', 0
            
         
         END
