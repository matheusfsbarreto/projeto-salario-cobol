       IDENTIFICATION DIVISION.
       PROGRAM-ID. SALARIO.
       
       ENVIRONMENT DIVISION.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NOME         PIC X(30) VALUE SPACES.
       01 WS-SALARIO-BASE PIC 9(7)V99 VALUE ZEROS.
       01 WS-TEMPO        PIC 9(2) VALUE ZEROS.
       01 WS-PERC-BONUS   PIC 9(3) VALUE ZEROS.
       01 WS-BONUS        PIC 9(7)V99 VALUE ZEROS.
       01 WS-SALARIO-FIN  PIC 9(7)V99 VALUE ZEROS.
       01 WS-OPCAO        PIC 9(1) VALUE ZEROS.

       PROCEDURE DIVISION.

       MAIN-PROCEDURE.
           PERFORM EXIBE-MENU
           PERFORM UNTIL WS-OPCAO = 2
               IF WS-OPCAO = 1
                   PERFORM ENTRADA-DADOS
                   PERFORM CALCULA-BONUS
                   PERFORM CALCULA-SALARIO
                   PERFORM EXIBE-RESULTADO
               END-IF
               PERFORM EXIBE-MENU
           END-PERFORM
           DISPLAY '================================'
           DISPLAY '   ATE LOGO!                    '
           DISPLAY '================================'
           STOP RUN.

       EXIBE-MENU.
           DISPLAY ' '
           DISPLAY '================================'
           DISPLAY '   SISTEMA DE SALARIO FINAL     '
           DISPLAY '================================'
           DISPLAY '  1 - CALCULAR SALARIO          '
           DISPLAY '  2 - SAIR                      '
           DISPLAY '================================'
           DISPLAY 'ESCOLHA UMA OPCAO: '
           ACCEPT WS-OPCAO.

       ENTRADA-DADOS.
           DISPLAY ' '
           DISPLAY '--- ENTRADA DE DADOS -----------'
           DISPLAY 'NOME DO FUNCIONARIO: '
           ACCEPT WS-NOME
           DISPLAY 'SALARIO BASE (SEM VIRGULA): '
           ACCEPT WS-SALARIO-BASE
           DISPLAY 'TEMPO DE EMPRESA (ANOS): '
           ACCEPT WS-TEMPO.

       CALCULA-BONUS.
           IF WS-TEMPO <= 1
               MOVE 5 TO WS-PERC-BONUS
           ELSE IF WS-TEMPO <= 5
               MOVE 10 TO WS-PERC-BONUS
           ELSE
               MOVE 15 TO WS-PERC-BONUS
           END-IF
           COMPUTE WS-BONUS =
               WS-SALARIO-BASE * WS-PERC-BONUS / 100.

       CALCULA-SALARIO.
           COMPUTE WS-SALARIO-FIN =
               WS-SALARIO-BASE + WS-BONUS.

       EXIBE-RESULTADO.
           DISPLAY ' '
           DISPLAY '================================'
           DISPLAY '   RESULTADO FINAL              '
           DISPLAY '================================'
           DISPLAY 'FUNCIONARIO : ' WS-NOME
           DISPLAY 'SALARIO BASE: R$ ' WS-SALARIO-BASE
           DISPLAY 'BONUS       : R$ ' WS-BONUS
           DISPLAY 'SALARIO FINAL: R$ ' WS-SALARIO-FIN
           DISPLAY '================================'.
