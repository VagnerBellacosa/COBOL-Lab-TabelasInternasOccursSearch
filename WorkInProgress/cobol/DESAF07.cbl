       IDENTIFICATION DIVISION.
       PROGRAM-ID. DESAF07.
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
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I >= 5
               COMPUTE WS-LIM = 5 - WS-I
               PERFORM VARYING WS-J FROM 1 BY 1
                   UNTIL WS-J > WS-LIM
                   COMPUTE WS-K = WS-J + 1
                   IF TB-CHAVE(WS-J) > TB-CHAVE(WS-K)
                       MOVE TB-ITEM(WS-J) TO WS-TEMP
                       MOVE TB-ITEM(WS-K) TO TB-ITEM(WS-J)
                       MOVE WS-TEMP TO TB-ITEM(WS-K)
                   END-IF
               END-PERFORM
           END-PERFORM

           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5
               DISPLAY TB-CHAVE(WS-I) ' ' TB-NOME(WS-I)
           END-PERFORM
           MOVE 0 TO RETURN-CODE
           GOBACK.
