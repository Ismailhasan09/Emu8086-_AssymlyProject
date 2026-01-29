.MODEL SMALL
.STACK 100H

.DATA
    ;FEATURE 1 & 2 
    trans_count DW 0
    trans_amounts DW 20 DUP(0)
    trans_types DB 20 DUP(0)
    
    ;FEATURE 1 var
    total_income DW 0
    total_expense DW 0
    current_balance DW 0
    
    ;FEATURE 6 VAR
    undo_ptr DW 0
    undo_amounts DW 10 DUP(0)
    undo_types DB 10 DUP(0)
    undo_actions DB 10 DUP(0)
    
    ;FEATURE 4 Var
    budget_limit DW 0
    budget_type DB 'N'
    current_expenses DW 0
    
    ;FEATURE 5 var
    emergency_fund DW 0
    fund_locked DB 0
    lock_code DW 1234
    borrowed_amount DW 0
    
    temp_amt DW 0
    temp_idx DW 0
    
    h1 DB 10,13,'=====================================$'
    h2 DB 10,13,'  PERSONAL FINANCE TRACKER$'
    h3 DB 10,13,'=====================================$'
    m1 DB 10,13,10,13,'MAIN MENU:$'
    m2 DB 10,13,'1. Add Transaction$'
    m3 DB 10,13,'2. View All Transactions$'
    m4 DB 10,13,'3. Edit Transaction$'
    m5 DB 10,13,'4. Delete Transaction$'
    m6 DB 10,13,'5. Search & Filter$'
    m7 DB 10,13,'6. Budget Management$'
    m8 DB 10,13,'7. Emergency Fund$'
    m9 DB 10,13,'8. Undo Last Action$'
    m10 DB 10,13,'9. Financial Summary$'
    m11 DB 10,13,'0. Exit$'
    pr DB 10,13,'Choice: $'
    t1 DB 10,13,'Type (I=Income/E=Expense): $'
    t2 DB 10,13,'Amount: $'
    t3 DB 10,13,'Success!$'
    t4 DB 10,13,'ID  Type  Amount$'
    t5 DB 10,13,'-------------------$'
    t6 DB 10,13,'No transactions yet.$'
    t7 DB 10,13,'Enter ID: $'
    t8 DB 10,13,'Deleted!$'
    s1 DB 10,13,'1.Filter Type 2.Range 3.Back: $'
    s2 DB 10,13,'Min: $'
    s3 DB 10,13,'Max: $'
    b1 DB 10,13,'Current Limit: $'
    b2 DB 10,13,'Current Expenses: $'
    b3 DB 10,13,'*** BUDGET EXCEEDED! ***$'
    b4 DB 10,13,'Type (D/M/N): $'
    b5 DB 10,13,'Set Limit: $'
    f1 DB 10,13,'Balance: $'
    f2 DB 10,13,'Borrowed: $'
    f3 DB 10,13,'Status: $'
    f4 DB 10,13,'LOCKED$'
    f5 DB 10,13,'UNLOCKED$'
    f6 DB 10,13,'1.Deposit 2.Withdraw 3.Lock 4.Back: $'
    f7 DB 10,13,'Deposit Amount: $'
    f8 DB 10,13,'Withdraw Amount: $'
    f9 DB 10,13,'Enter Code: $'
    f10 DB 10,13,'Wrong Code!$'
    f11 DB 10,13,'Insufficient!$'
    f12 DB 10,13,'Borrowed adjusted.$'
    u1 DB 10,13,'Undone!$'
    u2 DB 10,13,'Nothing to undo.$'
    sm1 DB 10,13,'Total Income: $'
    sm2 DB 10,13,'Total Expenses: $'
    sm3 DB 10,13,'Current Balance: $'
    sm4 DB 10,13,'Total Transactions: $'
    inv DB 10,13,'Invalid!$'
    pk DB 10,13,10,13,'Press key...$'
    sp DB '  $'

.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

MENU_LOOP:
    CALL CLR
    LEA DX,h1
    CALL PRT
    LEA DX,h2
    CALL PRT
    LEA DX,h3
    CALL PRT
    LEA DX,m1
    CALL PRT
    LEA DX,m2
    CALL PRT
    LEA DX,m3
    CALL PRT
    LEA DX,m4
    CALL PRT
    LEA DX,m5
    CALL PRT
    LEA DX,m6
    CALL PRT
    LEA DX,m7
    CALL PRT
    LEA DX,m8
    CALL PRT
    LEA DX,m9
    CALL PRT
    LEA DX,m10
    CALL PRT
    LEA DX,m11
    CALL PRT
    LEA DX,pr
    CALL PRT
    
    MOV AH,01H
    INT 21H
    
    CMP AL,'1'
    JE C1
    CMP AL,'2'
    JE C2
    CMP AL,'3'
    JE C3
    CMP AL,'4'
    JE C4
    CMP AL,'5'
    JE C5
    CMP AL,'6'
    JE C6
    CMP AL,'7'
    JE C7
    CMP AL,'8'
    JE C8
    CMP AL,'9'
    JE C9
    CMP AL,'0'
    JE C0
    JMP MENU_LOOP

C1: CALL ADD_T
    JMP MENU_LOOP
C2: CALL VIEW_T
    JMP MENU_LOOP
C3: CALL EDIT_T
    JMP MENU_LOOP
C4: CALL DEL_T
    JMP MENU_LOOP
C5: CALL SEARCH_T
    JMP MENU_LOOP
C6: CALL BUDGET_T
    JMP MENU_LOOP
C7: CALL FUND_T
    JMP MENU_LOOP
C8: CALL UNDO_T
    JMP MENU_LOOP
C9: CALL SUM_T
    JMP MENU_LOOP
C0: MOV AX,4C00H
    INT 21H
MAIN ENDP

;FEATURE 1
;FEATURE 2

ADD_T PROC
    CALL CLR
    MOV AX,trans_count
    CMP AX,20
    JGE FULL
    
    LEA DX,t1
    CALL PRT
    MOV AH,01H
    INT 21H
    MOV BL,AL
    
    CMP BL,'i'
    JE MI
    CMP BL,'I'
    JE VT
    CMP BL,'e'
    JE ME
    CMP BL,'E'
    JE VT
    JMP INVLD
    
MI: MOV BL,'I'
    JMP VT
ME: MOV BL,'E'
    
VT: LEA DX,t2
    CALL PRT
    CALL RN
    
    CMP AX,0
    JE INVLD
    
    MOV temp_amt,AX
    
    
    MOV SI,trans_count
    SHL SI,1
    MOV AX,temp_amt
    MOV trans_amounts[SI],AX
    
    MOV SI,trans_count
    MOV trans_types[SI],BL
    
    ;FEATURE 1 
    CMP BL,'I'
    JE UPD_INC
    
    MOV AX,temp_amt
    ADD total_expense,AX
    ADD current_expenses,AX
    SUB current_balance,AX
    
    ;FEATURE 4: CHK BUDGET LIM
    CALL CHK_BUD
    JMP PUSH_U
    
UPD_INC:
    MOV AX,temp_amt
    ADD total_income,AX
    ADD current_balance,AX
    
PUSH_U:
    ;FEATURE 6 
    CALL PUSH_UNDO
    MOV SI,undo_ptr
    DEC SI
    MOV AL,'A'
    MOV undo_actions[SI],AL
    
    INC trans_count
    LEA DX,t3
    CALL PRT
    CALL WAIT
    RET
    
FULL:
INVLD:
    LEA DX,inv
    CALL PRT
    CALL WAIT
    RET
ADD_T ENDP


;FEATURE 2 

VIEW_T PROC
    CALL CLR
    MOV AX,trans_count
    CMP AX,0
    JE NO_T
    
    LEA DX,t4
    CALL PRT
    LEA DX,t5
    CALL PRT
    
    MOV CX,trans_count
    MOV SI,0
    
VL: CALL NL
    MOV AX,SI
    INC AX
    CALL PN
    LEA DX,sp
    CALL PRT
    
    PUSH SI
    MOV BX,SI
    MOV DL,trans_types[BX]
    MOV AH,02H
    INT 21H
    POP SI
    LEA DX,sp
    CALL PRT
    
    PUSH SI
    SHL SI,1
    MOV AX,trans_amounts[SI]
    CALL PN
    POP SI
    
    INC SI
    LOOP VL
    
    CALL WAIT
    RET
    
NO_T:
    LEA DX,t6
    CALL PRT
    CALL WAIT
    RET
VIEW_T ENDP


;FEATURE 2 EDIT 

EDIT_T PROC
    CALL CLR
    MOV AX,trans_count
    CMP AX,0
    JE NO_ET
    
    LEA DX,t7
    CALL PRT
    CALL RN
    DEC AX
    
    CMP AX,trans_count
    JGE INV_ET
    CMP AX,0
    JL INV_ET
    
    MOV temp_idx,AX
    
    MOV SI,AX
    SHL SI,1
    MOV AX,trans_amounts[SI]
    MOV temp_amt,AX
    
    LEA DX,t2
    CALL PRT
    CALL RN
    
    CMP AX,0
    JE INV_ET
    
    ;FEATURE 1 Update
    MOV SI,temp_idx
    MOV BL,trans_types[SI]
    
    CMP BL,'I'
    JE ED_INC
    
    MOV BX,temp_amt
    SUB total_expense,BX
    SUB current_expenses,BX
    ADD current_balance,BX
    ADD total_expense,AX
    ADD current_expenses,AX
    SUB current_balance,AX
    JMP UPD_ARR
    
ED_INC:
    MOV BX,temp_amt
    SUB total_income,BX
    SUB current_balance,BX
    ADD total_income,AX
    ADD current_balance,AX
    
UPD_ARR:
    MOV SI,temp_idx
    SHL SI,1
    MOV trans_amounts[SI],AX
    
    ; FEATURE 6
    CALL PUSH_UNDO
    MOV SI,undo_ptr
    DEC SI
    MOV AL,'E'
    MOV undo_actions[SI],AL
    
    LEA DX,t3
    CALL PRT
    CALL WAIT
    RET
    
NO_ET:
INV_ET:
    LEA DX,inv
    CALL PRT
    CALL WAIT
    RET
EDIT_T ENDP


;FEATURE 2

DEL_T PROC
    CALL CLR
    MOV AX,trans_count
    CMP AX,0
    JE NO_DT
    
    LEA DX,t7
    CALL PRT
    CALL RN
    DEC AX
    
    CMP AX,trans_count
    JGE INV_DT
    CMP AX,0
    JL INV_DT
    
    MOV temp_idx,AX
    
    ;FEATURE 1
    MOV SI,AX
    SHL SI,1
    MOV AX,trans_amounts[SI]
    MOV temp_amt,AX
    
    MOV SI,temp_idx
    MOV BL,trans_types[SI]
    
    CMP BL,'I'
    JE DEL_INC
    
    MOV AX,temp_amt
    SUB total_expense,AX
    SUB current_expenses,AX
    ADD current_balance,AX
    JMP SHIFT
    
DEL_INC:
    MOV AX,temp_amt
    SUB total_income,AX
    SUB current_balance,AX
    
SHIFT:
    ;FEATURE 6
    CALL PUSH_UNDO
    MOV SI,undo_ptr
    DEC SI
    MOV AL,'D'
    MOV undo_actions[SI],AL
    
    
    MOV SI,temp_idx
    MOV CX,trans_count
    SUB CX,SI
    DEC CX
    
SHL:
    CMP CX,0
    JLE DEL_DN
    
    PUSH SI
    SHL SI,1
    MOV AX,trans_amounts[SI+2]
    MOV trans_amounts[SI],AX
    POP SI
    
    MOV AL,trans_types[SI+1]
    MOV trans_types[SI],AL
    
    INC SI
    DEC CX
    JMP SHL
    
DEL_DN:
    DEC trans_count
    LEA DX,t8
    CALL PRT
    CALL WAIT
    RET
    
NO_DT:
INV_DT:
    LEA DX,inv
    CALL PRT
    CALL WAIT
    RET
DEL_T ENDP


;FEATURE 3 FILTER 

SEARCH_T PROC
SMENU:
    CALL CLR
    LEA DX,s1
    CALL PRT
    MOV AH,01H
    INT 21H
    
    CMP AL,'1'
    JE FTYP
    CMP AL,'2'
    JE FRNG
    CMP AL,'3'
    JE SXIT
    JMP SMENU
    
FTYP:
    ;FEATURE 3:BY TYPE
    LEA DX,t1
    CALL PRT
    MOV AH,01H
    INT 21H
    
    CMP AL,'i'
    JE MKI
    CMP AL,'I'
    JE MKI_DONE
    CMP AL,'e'
    JE MKE
    CMP AL,'E'
    JE MKE_DONE
    JMP SMENU
    
MKI:
    MOV AL,'I'
MKI_DONE:
    MOV BL,AL
    JMP STF
    
MKE:
    MOV AL,'E'
MKE_DONE:
    MOV BL,AL
    
STF:
    CALL NL
    LEA DX,t4
    CALL PRT
    LEA DX,t5
    CALL PRT
    
    MOV CX,trans_count
    MOV SI,0
    
FLP:
    CMP CX,0
    JE FLP_DONE
    
   
    PUSH CX
    PUSH SI
    
   
    MOV AL,trans_types[SI]
    CMP AL,BL
    JNE SKF
    
    ; Prt ID
    CALL NL
    MOV AX,SI
    INC AX
    PUSH BX
    CALL PN
    POP BX
    LEA DX,sp
    PUSH BX
    CALL PRT
    POP BX
    
    ; Prt Type
    MOV DL,BL
    MOV AH,02H
    PUSH BX
    INT 21H
    POP BX
    LEA DX,sp
    PUSH BX
    CALL PRT
    POP BX
    
    ; Prt Amount
    SHL SI,1
    MOV AX,trans_amounts[SI]
    PUSH BX
    CALL PN
    POP BX
    
SKF:
    POP SI
    POP CX
    
    INC SI
    DEC CX
    JMP FLP
    
FLP_DONE:
    CALL WAIT
    JMP SMENU
    
FRNG:
    ; FEATURE 3:BY RANGE
    LEA DX,s2
    CALL PRT
    CALL RN
    MOV temp_amt,AX
    
    LEA DX,s3
    CALL PRT
    CALL RN
    MOV temp_idx,AX
    
    CALL NL
    LEA DX,t4
    CALL PRT
    LEA DX,t5
    CALL PRT
    
    MOV CX,trans_count
    MOV SI,0
    
RLP:
    CMP CX,0
    JE RLP_DONE
    
    
    PUSH CX
    PUSH SI
    
    
    SHL SI,1
    MOV AX,trans_amounts[SI]
    SHR SI,1
    
    ; Check if in range
    CMP AX,temp_amt
    JL SKR
    CMP AX,temp_idx
    JG SKR
    
    ; Prt ID
    CALL NL
    MOV AX,SI
    INC AX
    CALL PN
    LEA DX,sp
    CALL PRT
    
    ; Prt Type
    MOV DL,trans_types[SI]
    MOV AH,02H
    INT 21H
    LEA DX,sp
    CALL PRT
    
    ; Prt Amount
    SHL SI,1
    MOV AX,trans_amounts[SI]
    CALL PN
    
SKR:
    POP SI
    POP CX
    
    INC SI
    DEC CX
    JMP RLP
    
RLP_DONE:
    CALL WAIT
    JMP SMENU
    
SXIT:
    RET
SEARCH_T ENDP

; FEATURE 4: BUDGET LIMIT 

BUDGET_T PROC
    CALL CLR
    LEA DX,b1
    CALL PRT
    MOV AX,budget_limit
    CALL PN
    
    CALL NL
    LEA DX,b2
    CALL PRT
    MOV AX,current_expenses
    CALL PN
    
    ; FEATURE 4: CHK BUDGET EXCEED OR NOT
    MOV AX,current_expenses
    CMP AX,budget_limit
    JLE SNEW
    
    CMP budget_type,'N'
    JE SNEW
    
    CALL NL
    LEA DX,b3
    CALL PRT
    
SNEW:
    CALL NL
    LEA DX,b4
    CALL PRT
    MOV AH,01H
    INT 21H
    MOV budget_type,AL
    
    CMP AL,'N'
    JE BDON
    CMP AL,'n'
    JE BDON
    
    LEA DX,b5
    CALL PRT
    CALL RN
    MOV budget_limit,AX
    
BDON:
    LEA DX,t3
    CALL PRT
    CALL WAIT
    RET
BUDGET_T ENDP


; FEATURE 4: CHK BUDGET ALERT

CHK_BUD PROC
    CMP budget_type,'N'
    JE NCH
    
    MOV AX,current_expenses
    CMP AX,budget_limit
    JLE NCH
    
    CALL NL
    LEA DX,b3
    CALL PRT
    
NCH:
    RET
CHK_BUD ENDP


; FEATURE 5

FUND_T PROC
FMENU:
    CALL CLR
    LEA DX,f1
    CALL PRT
    MOV AX,emergency_fund
    CALL PN
    
    CALL NL
    LEA DX,f2
    CALL PRT
    MOV AX,borrowed_amount
    CALL PN
    
    CALL NL
    LEA DX,f3
    CALL PRT
    CMP fund_locked,1
    JE SLCK
    
    LEA DX,f5
    CALL PRT
    JMP SOPT
    
SLCK:
    LEA DX,f4
    CALL PRT
    
SOPT:
    LEA DX,f6
    CALL PRT
    MOV AH,01H
    INT 21H
    
    CMP AL,'1'
    JE FDEP
    CMP AL,'2'
    JE FWTH
    CMP AL,'3'
    JE FTOG
    CMP AL,'4'
    JE FXIT
    JMP FMENU
    
FDEP:
    ; FEATURE 5
    LEA DX,f7
    CALL PRT
    CALL RN
    
    MOV BX,borrowed_amount
    CMP BX,0
    JE NOBR
    
    CMP AX,BX
    JGE CLBR
    
    SUB borrowed_amount,AX
    CALL NL
    LEA DX,f12
    CALL PRT
    CALL WAIT
    JMP FMENU
    
CLBR:
    SUB AX,BX
    MOV borrowed_amount,0
    
NOBR:
    ADD emergency_fund,AX
    CALL NL
    LEA DX,t3
    CALL PRT
    CALL WAIT
    JMP FMENU
    
FWTH:
    ; FEATURE 5
    CMP fund_locked,1
    JE CHKCD
    JMP DOWTH
    
CHKCD:
    ; FEATURE 5
    LEA DX,f9
    CALL PRT
    CALL RN
    CMP AX,lock_code
    JNE WCODE
    
DOWTH:
    LEA DX,f8
    CALL PRT
    CALL RN
    
    PUSH AX
    MOV BX,emergency_fund
    POP AX
    CMP BX,AX
    JL INSF
    
    SUB emergency_fund,AX
    ADD borrowed_amount,AX
    CALL NL
    LEA DX,t3
    CALL PRT
    CALL WAIT
    JMP FMENU
    
WCODE:
    CALL NL
    LEA DX,f10
    CALL PRT
    CALL WAIT
    JMP FMENU
    
INSF:
    CALL NL
    LEA DX,f11
    CALL PRT
    CALL WAIT
    JMP FMENU
    
FTOG:
    ; FEATURE 5
    XOR fund_locked,1
    JMP FMENU
    
FXIT:
    RET
FUND_T ENDP


; FEATURE 6

UNDO_T PROC
    MOV AX,undo_ptr
    CMP AX,0
    JE NOUND
    
    ; FEATURE 6
    DEC undo_ptr
    MOV SI,undo_ptr
    MOV AL,undo_actions[SI]
    
    CMP AL,'A'
    JE UADD
    CMP AL,'D'
    JE UDEL
    CMP AL,'E'
    JE UEDIT
    
UADD:
    ; FEATURE 6
    DEC trans_count
    MOV SI,trans_count
    MOV BL,trans_types[SI]
    SHL SI,1
    MOV AX,trans_amounts[SI]
    
    CMP BL,'I'
    JE UADI
    
    SUB total_expense,AX
    SUB current_expenses,AX
    ADD current_balance,AX
    JMP UDON
    
UADI:
    SUB total_income,AX
    SUB current_balance,AX
    JMP UDON
    
UDEL:
    ; FEATURE 6
    INC trans_count
    JMP UDON
    
UEDIT:
    ; FEATURE 6
    JMP UDON
    
UDON:
    LEA DX,u1
    CALL PRT
    CALL WAIT
    RET
    
NOUND:
    LEA DX,u2
    CALL PRT
    CALL WAIT
    RET
UNDO_T ENDP


; FEATURE 1

SUM_T PROC
    CALL CLR
    LEA DX,sm1
    CALL PRT
    MOV AX,total_income
    CALL PN
    
    CALL NL
    LEA DX,sm2
    CALL PRT
    MOV AX,total_expense
    CALL PN
    
    CALL NL
    LEA DX,sm3
    CALL PRT
    MOV AX,current_balance
    CALL PN
    
    CALL NL
    LEA DX,sm4
    CALL PRT
    MOV AX,trans_count
    CALL PN
    
    CALL WAIT
    RET
SUM_T ENDP


; FEATURE 6

PUSH_UNDO PROC
    MOV SI,undo_ptr
    CMP SI,10
    JGE UFULL
    
    SHL SI,1
    MOV AX,temp_amt
    MOV undo_amounts[SI],AX
    
    INC undo_ptr
UFULL:
    RET
PUSH_UNDO ENDP



;READ NUM
RN PROC
    PUSH BX
    PUSH CX
    PUSH DX
    MOV BX,0
    MOV CX,10
    
RDL:
    MOV AH,01H
    INT 21H
    CMP AL,0DH
    JE RDD
    SUB AL,30H
    MOV AH,0
    PUSH AX
    MOV AX,BX
    MUL CX
    MOV BX,AX
    POP AX
    ADD BX,AX
    JMP RDL
    
RDD:
    MOV AX,BX
    POP DX
    POP CX
    POP BX
    RET
RN ENDP

;PRINT NUM
PN PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    MOV CX,0
    MOV BX,10
    
DVL:
    MOV DX,0
    DIV BX
    PUSH DX
    INC CX
    CMP AX,0
    JNE DVL
    
PRL:
    POP DX
    ADD DL,30H
    MOV AH,02H
    INT 21H
    LOOP PRL
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PN ENDP

;PRINT STR
PRT PROC
    MOV AH,09H
    INT 21H
    RET
PRT ENDP

; NEW LINE 
NL PROC
    PUSH AX
    PUSH DX
    MOV AH,02H
    MOV DL,0DH
    INT 21H
    MOV DL,0AH
    INT 21H
    POP DX
    POP AX
    RET
NL ENDP

; CLR SCREEN 
CLR PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    MOV AH,06H
    MOV AL,0
    MOV BH,07H
    MOV CX,0
    MOV DH,24
    MOV DL,79
    INT 10H
    MOV AH,02H
    MOV BH,0
    MOV DH,0
    MOV DL,0
    INT 10H
    POP DX
    POP CX
    POP BX
    POP AX
    RET
CLR ENDP

;WAIT 
WAIT PROC
    PUSH AX
    PUSH DX
    LEA DX,pk
    CALL PRT
    MOV AH,01H
    INT 21H
    POP DX
    POP AX
    RET
WAIT ENDP

END MAIN

