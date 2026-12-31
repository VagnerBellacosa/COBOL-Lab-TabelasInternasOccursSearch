       IDENTIFICATION DIVISION.
       PROGRAM-ID. DESAF02.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-TABELA.
          05 TB-NOME PIC X(10) OCCURS 10 TIMES
             INDEXED BY IDX-NOME.
       01 WS-I PIC 9(4) COMP.
       PROCEDURE DIVISION.
           MOVE 'COBOL' TO TB-NOME(1)
           MOVE 'JCL' TO TB-NOME(2)
           MOVE 'CICS' TO TB-NOME(3)
           MOVE 'DB2' TO TB-NOME(4)
           MOVE 'RACF' TO TB-NOME(5)
           MOVE 'IMS' TO TB-NOME(6)
           MOVE 'VSAM' TO TB-NOME(7)
           MOVE 'REXX' TO TB-NOME(8)
           MOVE 'MQ' TO TB-NOME(9)
           MOVE 'ZOWE' TO TB-NOME(10)
           SET IDX-NOME TO 1
           PERFORM 10 TIMES
               SET WS-I TO IDX-NOME
               DISPLAY WS-I ' ' TB-NOME(IDX-NOME)
               IF WS-I < 10
                   SET IDX-NOME UP BY 1
               END-IF
           END-PERFORM
           SET IDX-NOME DOWN BY 7
           DISPLAY 'DOWN BY 7: ' TB-NOME(IDX-NOME)
           MOVE 0 TO RETURN-CODE
           GOBACK.
