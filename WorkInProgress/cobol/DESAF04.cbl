       IDENTIFICATION DIVISION.
       PROGRAM-ID. DESAF04.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NOTAS.
          05 TB-ALUNO OCCURS 3 TIMES.
             10 TB-NOTA PIC 9(2)V99 OCCURS 4 TIMES.
       01 WS-I PIC 9(4) COMP.
       01 WS-J PIC 9(4) COMP.
       01 WS-SOMA PIC 9(3)V99 COMP-3.
       01 WS-MEDIA PIC 9(2)V99.
       01 WS-EDIT PIC 99.99.
       PROCEDURE DIVISION.
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 3
               PERFORM VARYING WS-J FROM 1 BY 1 UNTIL WS-J > 4
                   COMPUTE TB-NOTA(WS-I, WS-J) = WS-I + WS-J + 3
                   DISPLAY WS-I '/' WS-J ' ' TB-NOTA(WS-I, WS-J)
               END-PERFORM
           END-PERFORM

           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 3
               MOVE 0 TO WS-SOMA
               PERFORM VARYING WS-J FROM 1 BY 1 UNTIL WS-J > 4
                   ADD TB-NOTA(WS-I, WS-J) TO WS-SOMA
               END-PERFORM
               COMPUTE WS-MEDIA ROUNDED = WS-SOMA / 4
               MOVE WS-MEDIA TO WS-EDIT
               DISPLAY 'MEDIA ALUNO ' WS-I ': ' WS-EDIT
           END-PERFORM
           MOVE 0 TO RETURN-CODE
           GOBACK.
