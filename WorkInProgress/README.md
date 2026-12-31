# ☕ Bellacosa Academy — COBOL pelos labirintos da memória
## Soluções dos desafios OCCURS e missão secreta: O guardião da tabela

**Por Vagner Renato Bellacosa — Bellacosa Mainframe**

Bem-vindo, jovem Padawan! Este laboratório demonstra como organizar, carregar,
percorrer, ordenar e pesquisar tabelas COBOL no IBM Z. O objetivo não é decorar
comandos, mas entender endereçamento, estruturas de dados e custo algorítmico.

> Ambiente-alvo: IBM Enterprise COBOL 6.x para z/OS, batch, TSO/ISPF, JES e SDSF.
> Os exemplos são fontes para estudo; não são módulos já homologados em z/OS.

## 1. Mapa das missões

| Desafio | Solução | Conceito | Resultado esperado |
|---|---|---|---|
| 1 | [DESAF01](cobol/DESAF01.cbl) | OCCURS e subscrito | 10 tecnologias; acesso 3 = CICS |
| 2 | [DESAF02](cobol/DESAF02.cbl) | INDEXED BY, SET, UP/DOWN BY | percorre 10; retorna ao item 3 |
| 3 | [DESAF03](cobol/DESAF03.cbl) | matriz aluno × prova | aluno 2, prova 3 = 8,00 |
| 4 | [DESAF04](cobol/DESAF04.cbl) | cálculo da média | 6,50; 7,50; 8,50 |
| 5 | [DESAF05](cobol/DESAF05.cbl) | cubo filial × produto × mês | célula 2312; total anual 27678 |
| 6 | [DESAF06](cobol/DESAF06.cbl) | QSAM, ODO, validação | 1000 registros, ordem inversa |
| 7 | [DESAF07](cobol/DESAF07.cbl) | Bubble Sort de grupos | 10,20,30,40,50 |
| 8 | [DESAF08](cobol/DESAF08.cbl) | SEARCH, SORT, SEARCH ALL | SSD, posição ordenada 4 |
| 9 | [DESAF09](cobol/DESAF09.cbl) | duplicidade | 00030, RC 8 intencional |
| 10 | [DESAF10](cobol/DESAF10.cbl) | POINTER e LINKAGE | CICS → IMS |
| 11 | [GUARSEQ](cobol/GUARSEQ.cbl) / [GUARBIN](cobol/GUARBIN.cbl) | comparação CPU e elapsed | 750 encontradas, 250 ausentes |
| 12 | [DESAF12](cobol/DESAF12.cbl) | binária manual | SSD; chave 99999 ausente |
| Missão secreta | [GERADADO](cobol/GERADADO.cbl) + GUARSEQ + GUARBIN | 100 mil clientes, 1000 consultas | relatórios equivalentes |

## 2. Organização

```text
cobol/             Fontes em formato fixo (colunas 8–72)
jcl/               Jobs de compilação, geração de dados e execução
docs/              Guia dos algoritmos e homologação
tests/             Validação estática, modelo de referência e testes
README.md          Este guia
```

O gerador cria dados sintéticos, sem informação pessoal ou de produção.
Não é necessário baixar arquivos de terceiros nem instalar bibliotecas COBOL.

## 3. Preparação no TSO/ISPF

1. Entre no TSO e abra o ISPF. Em opção **3.2**, aloque os datasets abaixo.
   Substitua USERID pelo seu identificador. O JCL usa o símbolo `&SYSUID`.
2. Para os fontes e os jobs, use PDSE ou PDS conforme as regras locais.
   Para o executável, use uma PDSE de programas.
3. Para transferir os arquivos de GitHub ao host, utilize o mecanismo autorizado
   da sua instalação (Zowe Explorer, FTP em modo texto, IND$FILE ou equivalente).
   Converta de ASCII/UTF-8 para o CCSID EBCDIC do host quando apropriado;
   os fontes/JCLs deste pacote contêm apenas ASCII. Não transfira os fontes
   como binário para datasets de texto. Preserve espaços iniciais, FB 80,
   sem tabulações, BOM ou numeração automática.
4. Crie um membro para cada arquivo, retirando a extensão: DESAF01,
   GERADADO, COMPALL, etc. Todos os nomes cabem em oito caracteres.

| Dataset | Organização | RECFM | LRECL | Observação |
|---|---|---|---:|---|
| USERID.OCC.COBOL | PO/PDSE | FB | 80 | fontes |
| USERID.OCC.JCL | PO/PDSE | FB | 80 | jobs |
| USERID.OCC.LOAD | PO/PDSE | U | 0 | programas; DSNTYPE LIBRARY |
| USERID.OCC.MIL | PS | FB | 40 | criado por GERA |
| USERID.OCC.CLIENTES | PS | FB | 40 | criado por GERA |
| USERID.OCC.CHAVES | PS | FB | 6 | criado por GERA |

Use BLKSIZE=0 para os datasets FB quando permitido. As quantidades e unidades
de espaço de GERA são exemplos; ajuste à configuração SMS local.
Não é necessário alocar os três arquivos PS antes de GERA.

## 4. Compilando

1. Em ISPF 3.4, selecione USERID.OCC.JCL e edite COMPILA.
2. Ajuste JOB card (accounting, CLASS, MSGCLASS, NOTIFY) ao ambiente.
3. Altere `SET MBR=DESAF01` para o programa desejado.
4. Execute `SUB`. Em SDSF, use ST, localize OCCCOMP e confira o RETCODE conforme o painel.
5. Inspecione as mensagens do compilador e do binder (COBOL e LKED).
   Só execute o módulo se a compilação/linkedição estiverem bem-sucedidas.
   Prefira CC 0000; avisos precisam ser analisados, não ignorados.
6. Repita para cada módulo, ou envie COMPALL (14 compilações) se permitido.

IGYWCL é a procedure IBM de compilação e linkedição; seu nome, parâmetros e
bibliotecas podem variar conforme a instalação. Se não estiver na PROCLIB,
solicite o JCL padrão local. O Language Environment deve estar disponível.
SSRANGE verifica referências de tabelas em runtime; MAP e XREF ajudam a
interpretar a posição dos dados e os nomes utilizados.

## 5. Executando os desafios sem QSAM

Edite EXECUTA, troque `PGM=DESAF01` pelo nome do módulo e envie.
RUNDEMO executa os dez programas sem arquivo em um único job.
DESAF09 termina com CC 0008 de propósito; não é um ABEND.
No SDSF, use ST, comando de linha `?` no job para abrir a lista de saídas
e selecione SYSOUT do step desejado. O painel e os comandos disponíveis
dependem da configuração e das permissões.

Exemplo conceitual de saída:

```text
DIRETO: CICS
SEARCH: SSD
SEARCH ALL: SSD
POSICAO: 0004
99999: NAO ENCONTRADO
ANTES: CICS
DEPOIS: IMS
```

Os espaçamentos de PIC X e o formato dos itens binários podem variar na
apresentação. Consulte [docs/ALGORITMOS.md](docs/ALGORITMOS.md).

## 6. Criando dados sequenciais QSAM

Compile GERADADO e envie GERA. Ele cria três datasets:

- MIL: 1.000 produtos, chaves 001000 até 000001.
- CLIENTES: 100.000 clientes, chaves 100000 até 000001.
- CHAVES: 1.000 consultas (250 repetições de 4 chaves).

GERA usa DISP=(NEW,CATLG,DELETE); se os datasets já existem, não rode sem
revisar. Escolha novos nomes ou exclua **somente seus arquivos de laboratório**
após confirmação. Em caso de execução com RC não zero, considere os arquivos
potencialmente incompletos; rejeite-os e recrie antes de testar.

Layout MIL/CLIENTES: FB, LRECL=40, os campos são caracteres DISPLAY.

| Campo | Colunas | PIC |
|---|---|---|
| Código | 1–6 | 9(6) |
| Nome | 7–26 | X(20) |
| Reserva | 27–40 | X(14) |

O layout aqui é propositalmente diferente do artigo: usa seis dígitos para
representar 100000 clientes. Não utilize o layout anterior de cinco dígitos.

A segunda entrada (CHAVES) usa FB LRECL 6, apenas PIC 9(6).
Os quatro valores são 000001, 050000, 100000 e 100001. O último não existe.

## 7. Desafio 6: leitura de mil registros

Compile DESAF06, execute RUN06. A DD DADOSIN liga a tabela ao arquivo MIL.
O programa:

1. Abre o QSAM em INPUT e verifica FILE STATUS.
2. Lê registros até status 10 (fim).
3. Valida código numérico e capacidade antes de incrementar ODO.
4. Copia código e nome para a ocorrência que acabou de ativar.
5. Fecha o arquivo e exibe total, primeira e última chave.

Resultados esperados: total 001000, primeiro 001000, último 000001.
O contador lógico começa em zero. A memória máxima da tabela é limitada;
ODO não representa uma lista ilimitada. Se ultrapassar 1000 registros,
o programa termina RC 12 sem gravar fora da área.

## 8. Desafio 11 e missão secreta — O guardião da tabela

Compile GUARSEQ e GUARBIN. Envie BENCH após GERA. Os dois steps
LINEAR e BINARIA usam exatamente os mesmos datasets.

```text
CLIENTES (FB40) --> LOAD ODO --> SORT --> VALIDAR UNICIDADE
                                          |
CHAVES (FB6) ----------------------------> SEARCH / SEARCH ALL
                                          |
                                      SYSOUT + totais
```

A carga ordena **as duas versões**, e ambas verificam duplicidades; dessa
forma isolamos melhor a diferença de busca, embora o tempo total continue
incluindo leitura, ordenação, validação e emissão do relatório.

Cada consulta produz uma linha no SYSOUT do step com a chave e resultado.
Para os dados gerados, cada versão deve produzir 750 hits e 250 misses.
A sequência de saída deve coincidir; não compare cabeçalhos JES ou nomes
de step. Uma chave duplicada cancela a pesquisa com RC8. Um registro
inválido, erro de leitura ou limite ultrapassado gera RC12.

## 9. Medindo performance sem inventar números

1. Confira que os dois steps terminaram CC 0000.
2. Compare seus relatórios e totais.
3. No SDSF/JES, inspecione JESYSMSG e as estatísticas de step instaladas;
   se a instalação disponibilizar registros SMF tipo 30, use os campos
   de CPU e elapsed apropriados sob orientação do administrador.
4. Registre CPU e elapsed de cada step em docs/PERFORMANCE.md.
5. Repita várias vezes com as mesmas opções de compilação, dados, WLM e
   recursos disponíveis; inverta a ordem dos steps para controlar viés.
6. Para uma medição mais fina, instrumente apenas a fase de busca usando
   mecanismos de temporização aprovados pela instalação.

Para as quatro chaves de teste na tabela ordenada de 100000 itens, a busca
linear realiza teoricamente 1, 50000, 100000 e 100000 comparações de chave
por ciclo. Em 250 ciclos, isso equivale a 62.500.250 comparações conceituais.
A pesquisa binária necessita no máximo 17 comparações por consulta num
modelo clássico. Não há contagem instrumentada da implementação IBM;
não transforme isso em uma alegação de ganho de CPU.

## 10. Diagnóstico

| Situação | O que verificar |
|---|---|
| S806 | nome do módulo, STEPLIB, sucesso do binder |
| S013 | DCB, LRECL, RECFM e disponibilidade do dataset |
| S0C7 | conteúdo decimal válido |
| S0C4 / mensagem LE | limites, ponteiros, opções SSRANGE |
| RC 8 | duplicidade intencional ou detectada |
| RC 12 | erro de entrada, formato ou capacidade |

Os erros exatos variam por versão de Enterprise COBOL/LE e instalação.
Nenhum experimento deve ser feito sobre datasets de produção.

## 11. Como publicar no GitHub

Crie um **repositório vazio** no seu GitHub, por exemplo
`bellacosa-cobol-occurs-lab`. Extraia o ZIP e abra o terminal dentro da
pasta bellacosa-occurs. Se desejar, escolha uma licença antes de publicar.

```bash
git init
git add .
git commit -m "Bellacosa Academy: desafios OCCURS e QSAM"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/bellacosa-cobol-occurs-lab.git
git push -u origin main
```

Para publicar via interface web, use um repositório vazio e a opção
Add file > Upload files, mantendo a organização das pastas.
Não inclua credenciais, datasets corporativos, JOB cards de produção ou
identificadores confidenciais.

## 12. Referências e validação

- [IBM Enterprise COBOL 6.4 — SEARCH](https://www.ibm.com/docs/pt-br/cobol-zos/6.4.0?topic=statements-search-statement)
- [IBM Enterprise COBOL 6.4 — IGYWCL](https://www.ibm.com/docs/pt-br/cobol-zos/6.4.0?topic=procedure-compile-link-edit-igywcl)
- [IBM Enterprise COBOL 6.4 — Programming Guide, tabelas](https://www.ibm.com/docs/en/SS6SG3_6.4.0/pdf/pgmvs.pdf)
- [IBM Enterprise COBOL 6.4 — Language Reference](https://publibfp.dhe.ibm.com/epubs/pdf/igy6lr40.pdf)

Para repetir a validação estática local, execute `python tests/validate.py` a partir da raiz.

Validação local: formato, nomes de membros, referências JCL, resultados
matemáticos e modelos independentes. O compilador Enterprise COBOL, binder
e ambiente z/OS não estão disponíveis aqui. SYSOUTs são expectativas, não
logs reais; compile e homologue na instalação do aluno.

**Que a força do COBOL esteja com você, jovem Padawan!**
