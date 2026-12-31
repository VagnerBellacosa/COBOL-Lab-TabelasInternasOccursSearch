       IDENTIFICATION DIVISION.
       PROGRAM-ID. DESAF06.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARQ-DADOS ASSIGN TO DADOSIN
               ORGANIZATION IS SEQUENTIAL
               FILE STATUS IS FS-DADOS.
       DATA DIVISION.
       FILE SECTION.
       FD ARQ-DADOS
          RECORDING MODE IS F
          RECORD CONTAINS 40 CHARACTERS.
       01 REG-DADOS.
          05 REG-COD PIC 9(6).
          05 REG-NOME PIC X(20).
          05 FILLER PIC X(14).
       WORKING-STORAGE SECTION.
       01 FS-DADOS PIC XX.
       01 WS-EOF PIC X VALUE 'N'.
       01 WS-N PIC 9(6) COMP VALUE 0.
       01 WS-I PIC 9(6) COMP.
       01 WS-ANT PIC 9(6) COMP.
       01 WS-TABELA.
          05 TB-REG OCCURS 0 TO 1000 TIMES
             DEPENDING ON WS-N
             ASCENDING KEY IS TB-COD
             INDEXED BY IDX-REG.
             10 TB-COD PIC 9(6).
             10 TB-NOME PIC X(20).
       PROCEDURE DIVISION.
           PERFORM 1000-CARGA
           DISPLAY 'TOTAL: ' WS-N
           IF WS-N > 0
               DISPLAY 'PRIMEIRO COD: ' TB-COD(1)
               DISPLAY 'ULTIMO COD: ' TB-COD(WS-N)
           END-IF
           MOVE 0 TO RETURN-CODE
           GOBACK.

       1000-CARGA.
           OPEN INPUT ARQ-DADOS
           IF FS-DADOS NOT = '00' PERFORM 9000-ERRO END-IF
           PERFORM UNTIL WS-EOF = 'S'
               READ ARQ-DADOS
               EVALUATE FS-DADOS
                   WHEN '10' MOVE 'S' TO WS-EOF
                   WHEN '00'
                       IF REG-COD IS NOT NUMERIC
                           DISPLAY 'CHAVE INVALIDA'
                           PERFORM 9000-ERRO
                       END-IF
                       IF WS-N >= 1000
                           DISPLAY 'CAPACIDADE EXCEDIDA'
                           PERFORM 9000-ERRO
                       END-IF
                       ADD 1 TO WS-N
                       MOVE REG-COD TO TB-COD(WS-N)
                       MOVE REG-NOME TO TB-NOME(WS-N)
                   WHEN OTHER PERFORM 9000-ERRO
               END-EVALUATE
           END-PERFORM
           CLOSE ARQ-DADOS
           IF FS-DADOS NOT = '00' PERFORM 9000-ERRO END-IF.

       9000-ERRO.
           DISPLAY 'FILE STATUS DADOS: ' FS-DADOS
           MOVE 12 TO RETURN-CODE
           GOBACK.
