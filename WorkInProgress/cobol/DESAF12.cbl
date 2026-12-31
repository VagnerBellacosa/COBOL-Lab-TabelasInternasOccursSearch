       IDENTIFICATION DIVISION.
       PROGRAM-ID. DESAF12.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-TABELA.
          05 TB-ITEM OCCURS 5 TIMES
             ASCENDING KEY IS TB-CHAVE
             INDEXED BY IDX-ITEM.
             10 TB-CHAVE PIC 9(5).
             10 TB-NOME PIC X(15).
       01 WS-I PIC 9(4) COMP.
       01 WS-J PIC 9(4) COMP.
       01 WS-K PIC 9(4) COMP.
       01 WS-LIM PIC 9(4) COMP.
       01 WS-ALVO PIC 9(5) VALUE 40.
       01 WS-INI PIC S9(4) COMP.
       01 WS-FIM PIC S9(4) COMP.
       01 WS-MEIO PIC S9(4) COMP.
       01 WS-ACHOU PIC X.
       01 WS-COMP PIC 9(4).
       01 WS-TEMP PIC X(20).
       PROCEDURE DIVISION.
           MOVE 30 TO TB-CHAVE(1)
           MOVE 'TECLADO' TO TB-NOME(1)
           MOVE 10 TO TB-CHAVE(2)
           MOVE 'MONITOR' TO TB-NOME(2)
           MOVE 50 TO TB-CHAVE(3)
           MOVE 'MOUSE' TO TB-NOME(3)
           MOVE 20 TO TB-CHAVE(4)
           MOVE 'CABO USB' TO TB-NOME(4)
           MOVE 40 TO TB-CHAVE(5)
           MOVE 'SSD' TO TB-NOME(5)
           SORT TB-ITEM
           PERFORM 1000-PESQUISA
           MOVE 99999 TO WS-ALVO
           PERFORM 1000-PESQUISA
           MOVE 0 TO RETURN-CODE
           GOBACK.
       1000-PESQUISA.
           MOVE 1 TO WS-INI
           MOVE 5 TO WS-FIM
           MOVE 'N' TO WS-ACHOU
           MOVE 0 TO WS-COMP
           PERFORM UNTIL WS-INI > WS-FIM OR WS-ACHOU = 'S'
               COMPUTE WS-MEIO = (WS-INI + WS-FIM) / 2
               ADD 1 TO WS-COMP
               EVALUATE TRUE
                   WHEN TB-CHAVE(WS-MEIO) = WS-ALVO
                       MOVE 'S' TO WS-ACHOU
                       DISPLAY 'ACHOU: ' TB-NOME(WS-MEIO)
                   WHEN TB-CHAVE(WS-MEIO) < WS-ALVO
                       COMPUTE WS-INI = WS-MEIO + 1
                   WHEN OTHER
                       COMPUTE WS-FIM = WS-MEIO - 1
               END-EVALUATE
           END-PERFORM
           IF WS-ACHOU = 'N' DISPLAY 'NAO ENCONTRADO' END-IF
           DISPLAY 'CHAVE=' WS-ALVO ' COMP=' WS-COMP.
