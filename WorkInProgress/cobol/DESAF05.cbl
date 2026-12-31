       IDENTIFICATION DIVISION.
       PROGRAM-ID. DESAF05.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CUBO.
          05 TB-FILIAL OCCURS 3 TIMES.
             10 TB-PRODUTO OCCURS 4 TIMES.
                15 TB-VENDA PIC 9(5) OCCURS 12 TIMES.
       01 WS-I PIC 9(4) COMP.
       01 WS-J PIC 9(4) COMP.
       01 WS-K PIC 9(4) COMP.
       01 WS-ANO PIC 9(9).
       PROCEDURE DIVISION.
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 3
               PERFORM VARYING WS-J FROM 1 BY 1 UNTIL WS-J > 4
                   PERFORM VARYING WS-K FROM 1 BY 1 UNTIL WS-K > 12
                       COMPUTE TB-VENDA(WS-I, WS-J, WS-K) =
                           WS-I * 1000 + WS-J * 100 + WS-K
                   END-PERFORM
               END-PERFORM
           END-PERFORM
           DISPLAY 'CELULA(2,3,12): ' TB-VENDA(2, 3, 12)
           MOVE 0 TO WS-ANO
           PERFORM VARYING WS-K FROM 1 BY 1 UNTIL WS-K > 12
               ADD TB-VENDA(2, 3, WS-K) TO WS-ANO
           END-PERFORM
           DISPLAY 'TOTAL ANO (2,3): ' WS-ANO
           MOVE 0 TO RETURN-CODE
           GOBACK.
