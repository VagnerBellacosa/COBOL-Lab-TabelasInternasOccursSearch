       IDENTIFICATION DIVISION.
       PROGRAM-ID. GUARSEQ.
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ARQ-DADOS ASSIGN TO DADOSIN
               ORGANIZATION IS SEQUENTIAL
               FILE STATUS IS FS-DADOS.
           SELECT ARQ-KEY ASSIGN TO KEYIN
               ORGANIZATION IS SEQUENTIAL
               FILE STATUS IS FS-KEY.
       DATA DIVISION.
       FILE SECTION.
       FD ARQ-DADOS
          RECORDING MODE IS F
          RECORD CONTAINS 40 CHARACTERS.
       01 REG-DADOS.
          05 REG-COD PIC 9(6).
          05 REG-NOME PIC X(20).
          05 FILLER PIC X(14).
       FD ARQ-KEY
          RECORDING MODE IS F
          RECORD CONTAINS 6 CHARACTERS.
       01 REG-KEY.
          05 KEY-COD PIC 9(6).
       WORKING-STORAGE SECTION.
       01 FS-DADOS PIC XX.
       01 WS-EOF PIC X VALUE 'N'.
       01 WS-N PIC 9(6) COMP VALUE 0.
       01 WS-I PIC 9(6) COMP.
       01 WS-ANT PIC 9(6) COMP.
       01 WS-TABELA.
          05 TB-REG OCCURS 0 TO 100000 TIMES
             DEPENDING ON WS-N
             ASCENDING KEY IS TB-COD
             INDEXED BY IDX-REG.
             10 TB-COD PIC 9(6).
             10 TB-NOME PIC X(20).

       01 FS-KEY PIC XX.
       01 WS-KEYEOF PIC X VALUE 'N'.
       01 WS-FOUND PIC X.
       01 WS-HITS PIC 9(7) VALUE 0.
       01 WS-MISS PIC 9(7) VALUE 0.
       PROCEDURE DIVISION.
           PERFORM 1000-CARGA
           DISPLAY 'TOTAL CLIENTES: ' WS-N
           IF WS-N > 1
               SORT TB-REG
               PERFORM VARYING WS-I FROM 2 BY 1
                   UNTIL WS-I > WS-N
                   COMPUTE WS-ANT = WS-I - 1
                   IF TB-COD(WS-I) = TB-COD(WS-ANT)
                       DISPLAY 'DUPLICADA: ' TB-COD(WS-I)
                       MOVE 8 TO RETURN-CODE
                       GOBACK
                   END-IF
               END-PERFORM
           END-IF
           OPEN INPUT ARQ-KEY
           IF FS-KEY NOT = '00' PERFORM 9000-ERRO END-IF
           PERFORM UNTIL WS-KEYEOF = 'S'
               READ ARQ-KEY
               EVALUATE FS-KEY
                   WHEN '10' MOVE 'S' TO WS-KEYEOF
                   WHEN '00'
                       IF KEY-COD IS NOT NUMERIC
                           DISPLAY 'CHAVE DE PESQUISA INVALIDA'
                           PERFORM 9000-ERRO
                       END-IF
                       PERFORM 2000-BUSCA
                   WHEN OTHER PERFORM 9000-ERRO
               END-EVALUATE
           END-PERFORM
           CLOSE ARQ-KEY
           IF FS-KEY NOT = '00' PERFORM 9000-ERRO END-IF
           DISPLAY 'ENCONTRADOS: ' WS-HITS
           DISPLAY 'AUSENTES:    ' WS-MISS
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
                       IF WS-N >= 100000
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

       2000-BUSCA.
           MOVE 'N' TO WS-FOUND
           IF WS-N > 0
               SET IDX-REG TO 1
               SEARCH TB-REG
                   AT END CONTINUE
                   WHEN TB-COD(IDX-REG) = KEY-COD
                       MOVE 'S' TO WS-FOUND
               END-SEARCH
           END-IF
           IF WS-FOUND = 'S'
               ADD 1 TO WS-HITS
               DISPLAY KEY-COD ' ENCONTRADO ' TB-NOME(IDX-REG)
           ELSE
               ADD 1 TO WS-MISS
               DISPLAY KEY-COD ' NAO ENCONTRADO'
           END-IF.
       9000-ERRO.
           DISPLAY 'FILE STATUS DADOS/KEY: ' FS-DADOS '/' FS-KEY
           MOVE 12 TO RETURN-CODE
           GOBACK.
