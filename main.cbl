IDENTIFICATION DIVISION.
       PROGRAM-ID. MAIN.
       AUTHOR. FINTECH-CORE.

       ENVIRONMENT DIVISION.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-OPTION           PIC X(1).
       01  WS-ACCOUNT-ID       PIC 9(6).
       01  WS-AMOUNT           PIC 9(5)V99.
       01  WS-RESULT-CODE      PIC X(2).
       01  WS-BALANCE          PIC 9(7)V99 VALUE 1500.00.

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           PERFORM UNTIL WS-OPTION = '3'
               DISPLAY "========================================"
               DISPLAY "   REVOLUTIONARY COBOL FINTECH CORE     "
               DISPLAY "========================================"
               DISPLAY "1. Consultar Saldo"
               DISPLAY "2. Processar Transacao"
               DISPLAY "3. Sair"
               DISPLAY "Escolha uma opcao: " WITH NO ADVANCING
               ACCEPT WS-OPTION

               EVALUATE WS-OPTION
                   WHEN '1'
                       DISPLAY "Saldo Atual: R$ " WS-BALANCE
                   WHEN '2'
                       PERFORM PROCESS-TRANSACTION-UI
                   WHEN '3'
                       DISPLAY "Encerrando o sistema..."
                   WHEN OTHER
                       DISPLAY "Opcao invalida. Tente novamente."
               END-EVALUATE
           END-PERFORM.
           STOP RUN.

       PROCESS-TRANSACTION-UI.
           DISPLAY "Informe o ID da Conta (6 digitos): " 
                   WITH NO ADVANCING.
           ACCEPT WS-ACCOUNT-ID.
           DISPLAY "Informe o Valor da Transacao: " 
                   WITH NO ADVANCING.
           ACCEPT WS-AMOUNT.
           
           CALL 'TRANSACT' USING WS-ACCOUNT-ID, WS-AMOUNT, 
                                 WS-BALANCE, WS-RESULT-CODE.
           
           EVALUATE WS-RESULT-CODE
               WHEN '00'
                   DISPLAY "Transacao aprovada com sucesso!"
                   DISPLAY "Novo Saldo: R$ " WS-BALANCE
               WHEN '01'
                   DISPLAY "Erro: Valor invalido para transacao."
               WHEN '02'
                   DISPLAY "Erro: Saldo insuficiente."
               WHEN OTHER
                   DISPLAY "Erro desconhecido: " WS-RESULT-CODE
           END-EVALUATE.