IDENTIFICATION DIVISION.
       PROGRAM-ID. TRANSACT.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-LOG-MSG          PIC X(80).

       LINKAGE SECTION.
       01  LK-ACCOUNT-ID       PIC 9(6).
       01  LK-AMOUNT           PIC 9(5)V99.
       01  LK-BALANCE          PIC 9(7)V99.
       01  LK-RESULT-CODE      PIC X(2).

       PROCEDURE DIVISION USING LK-ACCOUNT-ID, LK-AMOUNT, 
                                LK-BALANCE, LK-RESULT-CODE.
       PROCESS-CORE.
           IF LK-AMOUNT <= 0 THEN
               MOVE '01' TO LK-RESULT-CODE
               GOBACK
           END-IF.

           IF LK-AMOUNT > LK-BALANCE THEN
               MOVE '02' TO LK-RESULT-CODE
               GOBACK
           END-IF.

           SUBTRACT LK-AMOUNT FROM LK-BALANCE.
           MOVE '00' TO LK-RESULT-CODE.

           STRING "CONTA: " LK-ACCOUNT-ID 
                  " | VALOR: " LK-AMOUNT 
                  " | SALDO NOVO: " LK-BALANCE
                  DELIMITED BY SIZE INTO WS-LOG-MSG.

           CALL 'AUDITLOG' USING WS-LOG-MSG.

           GOBACK.