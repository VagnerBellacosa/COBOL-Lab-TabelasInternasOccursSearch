       IDENTIFICATION DIVISION.
       PROGRAM-ID. DESAF01.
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
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 10
               DISPLAY WS-I ' ' TB-NOME(WS-I)
           END-PERFORM
           DISPLAY 'DIRETO: ' TB-NOME(3)
           MOVE 0 TO RETURN-CODE
           GOBACK.
