# O mapa do labirinto

## Subscrito e índice

Subscritos são posições lógicas, iniciando em 1. Para uma entrada fixa de
10 bytes, a posição 3 tem deslocamento (3−1)×10 = 20 bytes. Índices associados
a INDEXED BY são administrados pelo compilador. SET IDX TO 3 inicializa;
SET IDX UP BY 1 avança uma ocorrência; SET WS-I TO IDX converte a posição
para um inteiro. Não se deve usar ADD sobre um index-name.

## Dimensões

DESAF03 e DESAF04 usam três alunos e quatro provas; a prova é a dimensão
interna. O valor gerado é aluno + prova + 3. A linha de aluno 1 contém
5, 6, 7, 8; a média é 6,50. A linha 2 contém 6, 7, 8, 9; média 7,50.
A última média é 8,50.

DESAF05 usa 3 × 4 × 12 = 144 posições, 720 bytes de PIC 9(5) DISPLAY.
O deslocamento de (2,3,12) é (((2−1)×4+(3−1))×12+(12−1))×5 = 415.
O valor é 2000+300+12=2312.

## ODO e QSAM

Em GERADADO, OPEN OUTPUT, WRITE e CLOSE geram dados. DESAF06 usa
OPEN INPUT, READ, CLOSE. FILE STATUS '00' significa sucesso, '10' EOF;
outros status são erro. O contador ODO só aumenta antes de escrever um
elemento válido, após conferir a capacidade; jamais acesse a posição 0
ou uma ocorrência superior ao contador.

## Ordenação e busca

DESAF07 troca grupos completos de 20 bytes; código e nome permanecem
associados. O Bubble Sort examina pares adjacentes e empurra o maior para
o final. Em cinco elementos, executa 10 comparações.

DESAF08 inicializa o índice para SEARCH (linear), depois ordena a tabela
por seu ASCENDING KEY declarado com SORT. SEARCH ALL exige ordenação
compatível com a chave e, para resultado inequívoco, unicidade. O índice
é definido pelo próprio SEARCH ALL. Não consulte o item apontado pelo
índice em AT END. DESAF09 detecta duplicadas adjacentes após SORT.

DESAF12 emula a pesquisa binária: limites inclusivos L e R, ponto médio
inteiro (L+R)/2, redução para L=M+1 ou R=M−1. O campo de limites é assinado
para lidar com R=0; nenhuma referência ocorre quando L>R.

## Ponteiros

SET WS-PTR TO ADDRESS OF TB-NOME(3) obtém o endereço de uma entrada.
SET ADDRESS OF LK-NOME TO WS-PTR faz a LINKAGE apontar para a mesma área.
MOVE para LK-NOME altera a entrada original; não existe cópia. O ponteiro
não possui a semântica de chave comercial; após SORT o conteúdo naquele
endereço pode ser outro. Nunca dereferencie NULL nem use após liberar
memória. DESAF10 não aloca heap: aponta para memória válida de WS.

## Complexidade conceitual

Acesso direto O(1), pesquisa sequencial O(n), pesquisa binária O(log n),
Bubble Sort O(n²). A ordenação tem custo próprio. Tempo real de execução
depende de CPU, LE, dados, I/O, compilador e WLM.
