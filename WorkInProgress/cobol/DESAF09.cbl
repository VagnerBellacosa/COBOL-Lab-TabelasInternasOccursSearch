       IDENTIFICATION DIVISION.
       PROGRAM-ID. DESAF09.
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
           MOVE 30 TO TB-CHAVE(5)
           SORT TB-ITEM
           MOVE 'N' TO WS-ACHOU
           PERFORM VARYING WS-I FROM 2 BY 1 UNTIL WS-I > 5
               COMPUTE WS-J = WS-I - 1
               IF TB-CHAVE(WS-I) = TB-CHAVE(WS-J)
                   DISPLAY 'DUPLICADA: ' TB-CHAVE(WS-I)
                   MOVE 'S' TO WS-ACHOU
               END-IF
           END-PERFORM
           IF WS-ACHOU = 'S'
               DISPLAY 'SEARCH ALL CANCELADO'
               MOVE 8 TO RETURN-CODE
           ELSE
               MOVE 0 TO RETURN-CODE
           END-IF
           GOBACK.
