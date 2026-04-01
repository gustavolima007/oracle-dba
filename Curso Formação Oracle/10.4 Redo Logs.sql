REDO_LOG

https://docs.oracle.com/en/database/oracle/oracle-database/23/admin/managing-the-redo-log.html

RECAPITULANDO O QUE JA FALAMOS ANTERIORMENTE ...

Os arquivos de redo log no Oracle desempenham um papel crucial na recuperação 
e na consistência dos dados no banco de dados. 
O "redo log" é uma espécie de log de transações que registra todas as operacoes 
que realizam mudanças feitas nos dados, antes mesmos dos dados serem gravados
no datafile final, nos tablespaces permanentes, permitindo ainda a recuperação 
dos dados do banco de dados Oracle em um estado consistente, em caso de falhas.

Arquivos de redo log são arquivos salvos no sistema operacional.

Um banco de dados Oracle na atual versao é configurado com 3 arquivos de redo log, 
com 200M cada, mas a maioria dos grandes bancos de dados em producao tem mais de 3,
com incremento do tamanho de cada um destes arquivos.
 
Esses arquivos são gravados de forma automatica por um processo 
chamado LGWR(log writer) de forma circular, isto é, quando o último arquivo de log 
for preenchido, o primeiro arquivo de log será reutilizado. Por exemplo, se um banco de 
dados tiver três arquivos de redo log, os blocos serão gravados no arquivo1 até que ele 
seja preenchido, então o LGWR começa a gravar no arquivo2 (isso é chamado de log switch ). 
Quando o arquivo2 é preenchido, o LGWR muda para o arquivo3. 
Quando o arquivo3 é preenchido, o arquivo1 é reutilizado e assim por diante.

Quando uma transação é executada que insere, altera ou deleta dados, alem dos dados
atuais ja comitados anteriormente serem colocados no undo tablespace como vimos, 
os dados a serem alterados estarem sendo realizados no buffer cache (RAM),
as operacoes que alteraram, inserem ou deletam os 
dados são registradas no buffer do redo_log(memória ram) tambem de forma circular, 
e nos arquivos de redo log no disco antes de serem aplicadas aos blocos de dados reais 
no disco(datafiles). 
Esse processo é conhecido como "write-ahead logging" (registro antecipado) e este 
processo garante a integridade dos dados no datafile dos tablespaces permanentes.

Depois de alguns poucos segundos, o Oracle atraves de outro processo automatizados 
chamado checkpoint ira de forma assincrona verificar os dados que estao no buffer cache 
e ja comitados no redo log no disco e ira fazer um flush atraves de um processo chamado
DBWR (database writer) para o datafile final no tablespace permanente
destes dados ja garantidos no redo log file.

Se o banco de dados estiver sendo operado no modo archivelog, no momento de uma troca de
um dos 3 files do redo_log porque estava cheio, o processo ARCH 
ira copiar o conteúdo do arquivo do redo log recém-preenchido para o 
diretório ARCHIVE_LOG_DEST, dando ao arquivo de log arquivado um nome exclusivo 
usando um número sequencial. 
Esses arquivos de log arquivados podem ser usados ​​durante uma recuperação de banco 
de dados para restaurar transações feitas após o último backup completo do banco de 
dados. 

Se o processo ARCH não puder concluir a cópia antes que o Oracle precise usar o mesmo 
arquivo do redo log novamente, 
toda a atividade do banco de dados será interrompida 
até que o arquivamento seja concluído. 

Como isso pode ter um efeito significativo no 
desempenho, entao crie arquivos de redo log suficientes para evitar que isso aconteça, 
mas evite criar arquivos de redo log com dezenas ou centenas de gigabytes para a gravacao 
do ARCH ser mais rapida tambem, e evite arquivos menores que 200M PARA NÃO FICAR 
RECICLANDO A CADA MINUTO porque isto também aumentará o I/O para gravacao dos archives
e use discos ssd para o local dos files de redo_log e local dos archives.

O tamanho dos arquivos de redo log pode influenciar no desempenho, pois os 
comportamentos dos processos do Oracle que gravam os dados no disco vindos
dos dados que estavam no buffer cache ou buffer do redo log e do processo
do arquivador do redo log dependem dos tamanhos dos files do redo log. 

Geralmente, os arquivos de redo log maiores melhoram 
o desempenho. Os arquivos de redo log subdimensionados aumentam a atividade de 
checkpoint e gravacao dos ARCHiVES REDOLOGS e assim reduzem o desempenho. 
No entanto, arquivos de redo log pequenos e checkpoints frequentes 
reduzem o tempo de recuperação apos uma parada do Oracle.

Dessa forma, se a eficiência operacional diária 
é mais importante do que minimiza o tempo de recuperação, então, defina os arquivos 
de log redo on-line para um valor relativamente grande. Centenas de MB ATE POUCOS GB 
é um tamanho normal para bancos de dados do Oracle, mas a forma preferida para determinar o tamanho 
dos arquivos de log redo é executar uma carga de 
trabalho típica do banco de dados por um tempo. Em seguida, execute a consulta 
a seguir para obter o tamanho ideal de logs redo:

select optimal_logfile_size from v$instance_recovery;

VAMOS DAR UMA PARADA AQUI PARA VC ASSISTIR ESTES 3 VIDEOS.
ESTÁ EM ESPANHOL MAS É DE FACIL ENTENDIMENTO E FOI A MELHOR EXPLICACAO QUE ACHEI
NAI INTERNET. LIGUE A LEGENDA.

Videos interessantes: ligue no youtube a legenda
https://youtu.be/rV1Q4VEitlw?feature=shared
https://www.youtube.com/watch?v=xnD9rW84b8U&list=PL5jw-8qeuyO2QUDlOOvJQ4jgshfr03L_I&index=88&t=13s&ab_channel=JorgeSanchez
https://www.youtube.com/watch?v=bwiUj2VsRO0&list=PL5jw-8qeuyO2QUDlOOvJQ4jgshfr03L_I&index=86&t=31s&ab_channel=JorgeSanchez


-----


DICA: Ver imagem sobre arquitetura: 
D:\Backups\videoscursoudemyBK\ORACLE\images\memory_structure_11.jpg

CURIOSIDADE:
DIFERENTE DO SQL SERVER QUE TEM ARQUIVOS DE LOG LDF PARA CADA BANCO DE DADOS, 
NO ORACLE O REDO_LOG EH PARA TODO A INSTANCIA ORACLE.

-----

Monitorando alternâncias do redo log online no Oracle (Redo Log Switch Frequency)

Leia mais: https://eduardolegatti.blogspot.com/2017/05/monitorando-alternancias-do-redo-log.html#ixzz8Ys5rmg7z
Under Creative Commons License: Attribution Non-Commercial

"Uma situação que pode acontecer em um ambiente de banco de dados Oracle é o aumento 
expressivo no número de dados de "redo" gerados pelo aumento do número de transações 
ao longo do tempo ou até mesmo por alguma operação isolada. A consequência imediata 
no número de transações que afetam grandes quantidades de dados é o número excessivo 
de "redo log switches" ou alternâncias de log gerados um curto espaço de tempo. 
Em ambientes Oracle que operam em modo ARCHIVELOG a geração excessiva de archive logs 
por conta de várias operações de alternâncias de log em um curto espaço de tempo pode 
ocasionar problemas como: espaço livre em disco, tempo de backup, entre outros. 
Portanto, é importante monitorar a quantidade de redo log switches ocorridas 
na última hora. Vale a pena salientar que o tamanho do arquivo de redo log online 
influencia na quantidade de alternâncias de log realizadas."

Atraves do comando abaixo poderá verificar quais sessoes de users estao
gerando mais transacoes de redo e undo e vindo de qual programa.

SELECT s.sid, s.serial#, s.username, s.program, t.used_ublk, t.used_urec
 FROM v$session s, v$transaction t
 WHERE s.taddr = t.addr
 ORDER BY s.sid DESC, s.serial# DESC;

Atraves do comando abaixo podera verificar a quantidade de "redo size" gerada 
para cada sessão de usuario no banco de dados.

SELECT s.sid, sn.SERIAL#, sn.username,  n.name,  ROUND (VALUE / 1024 / 1024, 2) 
 redo_mb,  sn.status,  sn.TYPE  FROM v$sesstat s  JOIN v$statname n 
 ON n.statistic# = s.statistic#  JOIN v$session sn ON sn.sid = s.sid 
  WHERE n.name LIKE 'redo size' AND s.VALUE <> 0  ORDER BY redo_mb DESC;

Segue abaixo uma consulta que retorna a porcentagem utilizada do arquivo de redo log 
online corrente antes de realizar uma operação de alternância de log.

SELECT le.lenum "Group#",  le.leseq "Current log sequence No", 
 ROUND (100 * cp.cpodr_bno / (le.lesiz - 28770), 2) "Percent Full", 
 cp.cpodr_bno "Current Block No",  le.lesiz * le.lebsz / 1024 / 1024 "Size of Log in MB" 
 FROM x$kcccp cp, x$kccle le WHERE le.leseq = CP.cpodr_seq 
  AND BITAND (le.leflg, 24) = 8;

IMPORTANTE MONITORAR O PERCENTUAL FULL E A QUANTIDADE DE VEZES QUE OCORRE ALTERNANCIA
DOS ARQUIVOS DE REDO LOG ON LINE, PRINCIPALMENTE SE O ARQUIVAMENTO DO LOG DO REDO
ESTIVER ATIVADO, PORQUE ISTO GERA MAIS I/O E PERDA DE PERFORMANCE.

DICA:
Atraves do comando abaixo, podera verificar por dia e hora quantas vezes
cada um dos 3 files do redo log foram reciclados:

SELECT TO_CHAR(FIRST_TIME,'YYYY-MM-DD') DAY,
 TO_CHAR(FIRST_TIME,'HH24') HOUR,
 COUNT(*) TOTAL
 FROM V$LOG_HISTORY
 GROUP BY TO_CHAR(FIRST_TIME,'YYYY-MM-DD'),TO_CHAR(FIRST_TIME,'HH24')
 ORDER BY TO_CHAR(FIRST_TIME,'YYYY-MM-DD'),TO_CHAR(FIRST_TIME,'HH24')
 ASC;

Uma troca de log e arquivamento pode ser estressante para o sistema operacional, 
pois aciona muitos arquivos de abertura/fechamento, muito E/S de disco. 
Também há algum estresse na instância: haverá um curto período em que você não poderá 
gravar no buffer do redo log, porque ele podera estar todo preenchido enquanto a troca 
do file do redo log estiver 
em andamento e não poderá ser liberado até que a troca seja concluída gerando waits
para o Oracle, entao, se estiver havendo muitas trocas por dia e problemas
de performance no seu ambiente, pense em aumentar o tamanho dos files do redo log
e até a quantidade de files.

---

Multiplexando arquivos de redo log

Para se proteger contra uma falha envolvendo o próprio redo log, o Oracle Database 
permite um redo log multiplexado , o que significa que duas ou mais cópias idênticas 
do redo log podem ser mantidas automaticamente em locais separados. 
Para maior benefício, esses locais devem estar em discos separados. 
Mesmo que todas as cópias do redo log estejam no mesmo disco, a redundância pode ajudar 
a proteger contra erros de E/S, corrupção de arquivos e assim por diante. 
Quando os arquivos de redo log são multiplexados, o LGWR grava simultaneamente as 
mesmas informações de redo log em vários arquivos de redo log idênticos, 
eliminando assim um único ponto de falha de redo log.

A multiplexação é implementada criando grupos de arquivos de redo log. Um grupo 
consiste em um arquivo de redo log e suas cópias multiplexadas. 
Cada cópia idêntica é considerada membro do grupo. 
Cada grupo de redo log é definido por um número, como grupo 1, grupo 2 e assim 
por diante.

DICA: Ver imagem sobre grupo de redo_log> 
D:\Backups\videoscursoudemyBK\ORACLE\images\gruporedolog.gif

Na Figura 9-2 , ambos A_LOG1 e B_LOG1 são membros do Grupo 1, e A_LOG2 e B_LOG2 
são membros do Grupo 2, 
e assim por diante. Cada membro de um grupo deve ter o mesmo tamanho.

Cada membro de um grupo de arquivos de log está ativo simultaneamente – é gravado pelo
 LGWR – conforme indicado pelos números 
de sequência de log idênticos atribuídos pelo LGWR. Na Figura 9-2 , primeiro o LGWR 
grava em A_LOG1 e B_LOG1 e quando enche os 2 arquivos pois sao iguais, 
o LGWR grava em A_LOG2 e B_LOG2 e assim por diante. LGWR nunca escreve 
para membros de grupos diferentes (por exemplo, para A_LOG1 e B_LOG2).

Observação:A Oracle recomenda multiplexar seus arquivos de redo log. A perda dos dados 
do arquivo de log pode ser catastrófica se a recuperação for necessária. 
Observe que quando você multiplexa o redo log, o banco de dados deve aumentar a 
quantidade de E/S que ele executa. 
Dependendo da sua configuração, isso poderá afetar o desempenho geral do banco 
de dados então procure salvar em discos diferentes e discos rápidos (SSD).

Para ganhos ainda maiores de performance, os arquivos de dados (os files dos tablespaces)
e os archives do redo log também devem ser colocados em discos diferentes 
dos arquivos de redo log online para reduzir 
a contenção na gravação de blocos de dados e registros de redo.


Escolhendo o número de arquivos de redo log

A melhor maneira de determinar o número apropriado de arquivos de redo log para uma 
instância de banco de dados e o tamanho de cada file 
é testar diferentes configurações e monitorar seu ambiente e solicitar
ao aconselhador do Oracle um valor, mas um numero inicial entre 3 e 6 files e entre 
200M e 1GB é um bom numero para começar. 

--------

LAB

- Vamos rodar este comando para vermos quantos grupos de redo_log existem 
e qual é o atual que o Oracle está usando para gravar as transacoes.

select group#, sequence#, status from v$log; 

    GROUP#  SEQUENCE# STATUS
---------- ---------- ----------------
         1          1 INACTIVE
         2          2 INACTIVE
         3          3 CURRENT

Por padrão de instalacao, temos 3 grupos para os files de redo_log com 3 files 
de redo_log com 200M em cada arquivo, na atual versao do Oracle.
O grupo corrente é o 3, no exemplo acima.

- Vamos ver onde estão os arquivos

SELECT group#, member FROM v$logfile;

    GROUP#
----------
MEMBER
--------------------------------------------------------------------------------
         3
C:\APP\ADMINISTRATOR\ORADATA\ORCL\REDO03.LOG

         2
C:\APP\ADMINISTRATOR\ORADATA\ORCL\REDO02.LOG

         1
C:\APP\ADMINISTRATOR\ORADATA\ORCL\REDO01.LOG

Como o grupo atual marcado para uso, o arquivo atual de redo_log que está 
sendo usado é o REDO03.LOG.

Vá no diretório C:\APP\VBOXUSER\ORADATA\ORCL\ 
e veja estes arquivos.


- Para confirmar o arquivo redo_log corrente:

select member, l.status from v$log l, v$logfile f where l.group# = 
  f.group# and l.status = 'CURRENT';

MEMBER                                                  STATUS
------------------------------------------------------- ----------------
C:\APP\ADMINISTRATOR\ORADATA\ORCL\REDO03.LOG            CURRENT

---------------

LAB

- Se voce precisar adicionar novo grupo de redo_logs com mais arquivos,
 para ter maios disponibilidade, caso um dos arquivos de problema.

ALTER DATABASE ADD LOGFILE GROUP 4 
 ('C:\APP\VBOXUSER\ORADATA\ORCL\group1_member1.log',
 'C:\APP\ADMINISTRATOR\ORADATA\ORCL\group1_member2.log') SIZE 100M;

Rode e veja este novo grupo criado, mas ele ainda não está sendo usado:

SELECT group#, member FROM v$logfile;

select group#, sequence#, status from v$log; 

    GROUP#  SEQUENCE# STATUS
---------- ---------- ----------------
         1          1 INACTIVE
         2          2 INACTIVE
         3          3 CURRENT
         4          0 UNUSED

Os grupos 1 e 2 já estão fazendo parte do ciclo para gravacao das transacoes nos files 
do redo_log e já estão arquivados para algum processo de recovery se for necessário. 
Nos ligamos esta opcao para arquivar os logs de forma automatica, lembra?  
ALTER DATABASE ARCHIVELOG;
Este comando coloca o banco de dados no modo de arquivamento de logs, permitindo que os 
logs online sejam arquivados em outro local do disco, depois de serem preenchidos. 
Com o modo de arquivamento ativado, os arquivos de redo log online são arquivados após 
serem preenchidos, e os arquivos de redo log 
arquivados são essenciais para a recuperação completa do banco de dados.

O grupo 3 é onde temos os files de redo_log sendo usados e o novo grupo 4 ainda não 
está sendo usado. 

Certamente será usado quando os files do redo_log encherem ou em um restart do Oracle. 
Se nao existisse 
o novo grupo 4, seria usado o grupo 1 novamente, porque é um processo ciclico de ir 
gravando as transacoes no file atual de redo_log até encher, o mesmo é arquivado
de forma automática em um outro diretorio para fazermos backup para fita ou outro 
disco ou nuvem.

Os files do redo_log do volume padrao C:\APP\ADMINISTRATOR\ORADATA\ORCL\
ou C:\APP\VBOXUSER\ORADATA\ORCL\ dependendo de como foi instalado
vão sendo usados e reciclados para receber novas transacoes. O tamanho dos files 
do redo_log e a quantidade, depende do numero de transacoes que cada banco de dados 
realizada.
O ideal seja criarmos um tamanho de file do redo_log que evite 
a cada 1 ou 2 minutos esta reciclagem, mas em torno de 30 minutos, de acordo com 
orientacao da Oracle. Ai
voce vai ter que acompanhar de quanto em quanto tempo, o file usado muda, através por 
exemplo de comandos como o que vimos: 

select member, l.status from v$log l, v$logfile f 
where l.group# = f.group# and l.status = 'CURRENT';

SELECT TO_CHAR(FIRST_TIME,'YYYY-MM-DD') DAY,
 TO_CHAR(FIRST_TIME,'HH24') HOUR,
 COUNT(*) TOTAL
 FROM V$LOG_HISTORY
 GROUP BY TO_CHAR(FIRST_TIME,'YYYY-MM-DD'),TO_CHAR(FIRST_TIME,'HH24')
 ORDER BY TO_CHAR(FIRST_TIME,'YYYY-MM-DD'),TO_CHAR(FIRST_TIME,'HH24')
 ASC;

obs: Tudo que foi feito até agora no windows server, seria a mesma coisa no LInux, 
apenas ao inves de c: e a barra \, iria usar caminho como /app/.../group_member.log


-------------------------------

LAB

Execute:

SELECT group#, member FROM v$logfile;

O resultado indica que existem 4 grupos de redo log, numerados como 1, 2, 3 e 4, 
e cada grupo 
possui um único membro de redo log com excessao do grupo 4 que criamos
ja com 2 files. Cada membro de redo log é um arquivo físico que armazena as informações 
de redo log e que o grupo 4, tem já dois arquivos
que trabalham em redundancia, mas o ideal seria que estes arquivos estivessem 
sidos criados em disco separados, para aumentar ainda mais a disponibilidade.


    GROUP#
----------
MEMBER
--------------------------------------------------------------------------------
         3
C:\APP\ADMINISTRATOR\ORADATA\ORCL\REDO03.LOG

         2
C:\APP\ADMINISTRATOR\ORADATA\ORCL\REDO02.LOG

         1
C:\APP\ADMINISTRATOR\ORADATA\ORCL\REDO01.LOG


    GROUP#
----------
MEMBER
--------------------------------------------------------------------------------
         4
C:\APP\ADMINISTRATOR\ORADATA\ORCL\GROUP1_MEMBER1.LOG

         4
C:\APP\ADMINISTRATOR\ORADATA\ORCL\GROUP1_MEMBER2.LOG

--- Vamos melhorar a saida, rode:

column member for A55;

O comando COLUMN no Oracle SQL*Plus é utilizado para formatar a exibição de colunas 
ao executar consultas. 
No meu caso, o comando COLUMN member FOR A55; está formatando a exibição da coluna 
chamada member para que ela tenha uma largura máxima de 55 caracteres.

SELECT group#, member FROM v$logfile;

----

DICA: A presença de apenas um membro por grupo pode aumentar o risco de perda 
de dados em caso de falha no disco onde o membro está armazenado.

Para melhorar a resiliência do seu sistema, você pode considerar criar novos grupos 
adicionando pelo menos 2 membros a cada grupo de redo log, já
em locais, preferencialmente em discos diferentes e depois remover os grupos 
anteriores com apenas 1 arquivo de redo_log

Isso pode ser feito usando o comando ALTER DATABASE ADD LOGFILE GROUP ... 

VAMOS RODAR NO SQLPLUS:

ALTER DATABASE ADD LOGFILE GROUP 5 
 ('C:\APP\ADMINISTRATOR\ORADATA\ORCL\GRUPO_REDO01.LOG', 
 'C:\oracle\GRUPO_REDO01.LOG') SIZE 200M;

ALTER DATABASE ADD LOGFILE GROUP 6 
 ('C:\APP\ADMINISTRATOR\ORADATA\ORCL\GRUPO_REDO02.LOG', 
 'C:\oracle\GRUPO_REDO02.LOG') SIZE 200M;

ALTER DATABASE ADD LOGFILE GROUP 7 
 ('C:\APP\ADMINISTRATOR\ORADATA\ORCL\GRUPO_REDO03.LOG', 
 'C:\oracle\GRUPO_REDO03.LOG') SIZE 200M;

Vamos ver os arquivos criados em C:\APP\ADMINISTRATOR\ORADATA\ORCL\ e C:\oracle\

Execute:
SELECT group#, member FROM v$logfile;

e vamos ver o resumo dos grupo:

select group#, sequence#, status from v$log; 

    GROUP#  SEQUENCE# STATUS
---------- ---------- ----------------
         1          1 INACTIVE
         2          2 INACTIVE
         3          3 CURRENT
         4          0 UNUSED
         5          0 UNUSED
         6          0 UNUSED
         7          0 UNUSED

- Agora vamos confirmar o numero de membro nos grupos existentes:

select group#,sequence#,status,members from v$log;

    GROUP#  SEQUENCE# STATUS              MEMBERS
---------- ---------- ---------------- ----------
         1          1 INACTIVE                  1
         2          2 INACTIVE                  1
         3          3 CURRENT                   1
         4          0 UNUSED                    2
         5          0 UNUSED                    2
         6          0 UNUSED                    2
         7          0 UNUSED                    2

- - Se quisermos criar um novo grupo com 3 membros:

ALTER DATABASE ADD LOGFILE GROUP 8 
 ('C:\APP\ADMINISTRATOR\ORADATA\ORCL\GR_REDO01.LOG', 
 'C:\oracle\GR_REDO02.LOG', 
 'C:\oracle\GR_REDO03.LOG') SIZE 100M;

select group#,sequence#,status,members from v$log;

    GROUP#  SEQUENCE# STATUS              MEMBERS
---------- ---------- ---------------- ----------
         1          1 INACTIVE                  1
         2          2 INACTIVE                  1
         3          3 CURRENT                   1
         4          0 UNUSED                    2
         5          0 UNUSED                    2
         6          0 UNUSED                    2
         7          0 UNUSED                    2
         8          0 UNUSED                    3

Mas neste caso, acho que nao teria sentido, criarmos 3 files sendo 2 deles no mesmo 
disco. Acho que 2 files em cada grupo já seria suficiente, 
com tamanho adequado para não ficar a todo momento fazendo reciclagem para outros 
grupos de redo_log.
Vamos ver daqui há pouco como deletar files dos grupos.

------

LAB

- Se quisermos adicionar 1 file redo_log (member) para um grupo existente, 
por exemplo um dos 3 grupos que tem apenas 1 membro, e assim aumentarmos a contingencia
para estes grupos, basta executar:

alter database add logfile member 'C:\oracle\GR_REDO01.LOG' to group 1;

select group#,sequence#,status,members from v$log;

    GROUP#  SEQUENCE# STATUS              MEMBERS
---------- ---------- ---------------- ----------
         1          1 INACTIVE                  2
         2          2 INACTIVE                  1
         3          3 CURRENT                   1
         4          0 UNUSED                    2
         5          0 UNUSED                    2
         6          0 UNUSED                    2
         7          0 UNUSED                    2
         8          0 UNUSED                    3

Podemos fazer o mesmo, para os outros 2 grupos que tem apenas 1 member, para 
aumentarmos a segurança do nosso ambiente de producao, quando
houver uma reciclagem de uso do oracle para estes novos grupos que tem apenas 
1 file de redo_log.

----------

LAB

Vamos conferir que o grupo 3 ainda é o corrente que está sendo usado pelo Oracle.

select group#, sequence#, status from v$log;

    GROUP#  SEQUENCE# STATUS
---------- ---------- ----------------
         1          1 INACTIVE
         2          2 INACTIVE
         3          3 CURRENT
         4          0 UNUSED
         5          0 UNUSED
         6          0 UNUSED
         7          0 UNUSED
         8          0 UNUSED

- Agora e se quisermos deletar arquivo do redo_log file?
Vamos deletar o C:\oracle\GR_REDO01.LOG que está no grupo 1.

alter database drop logfile member 'C:\oracle\GRUPO_REDO03.LOG';

O grupo 1 retornou a ter apenas 1 member.

select group#,sequence#,status,members from v$log;

    GROUP#  SEQUENCE# STATUS              MEMBERS
---------- ---------- ---------------- ----------
         1          1 INACTIVE                  1
         2          2 INACTIVE                  1
         3          3 CURRENT                   1
         4          0 UNUSED                    2
         5          0 UNUSED                    2
         6          0 UNUSED                    2
         7          0 UNUSED                    2
         8          0 UNUSED                    3


- e se quisermos deletar os grupos pelo numero deles: Por exemplo, vamos deletar 
o grupo 8

alter database drop logfile group 8;

select group#,sequence#,status,members from v$log;

Podemos ir no disco e deletar os arquivos fisicos que deletamos de forma logica 
dentro do oracle, mas antes disto, garanta que tenha backup destes files 
porque é sempre uma protecao a mais.

Falando nisto, vamos confirmar se realmente nossos redo_files que foram 
reciclados estão sendo feitos copias de segurança como archives.

----------

LAB

Vamos rodar este comando a fim de verificarmos se o Oracle está arquivando mesmo nossos 
files de redo_file em outro local, como segurança, porque
poderemos precisar de todos estes arquivos, para restaurarmos algum backup ou mesmo 
para processo de flashback, como vimos.

select group#, sequence#, status, members, archived from v$log;

    GROUP#  SEQUENCE# STATUS              MEMBERS ARC
---------- ---------- ---------------- ---------- ---
         1          1 INACTIVE                  1 YES
         2          2 INACTIVE                  1 YES
         3          3 CURRENT                   1 NO
         4          0 UNUSED                    2 YES
         5          0 UNUSED                    2 YES
         6          0 UNUSED                    2 YES
         7          0 UNUSED                    2 YES

Estão sim, porque ativamos esta opcão no banco de dados Oracle 
(ALTER DATABASE ARCHIVELOG;). 

O unico que não está arquivado é o que está ainda sendo usado, 
para guardar as transacoes correntes, 
mas assim que este arquivo de redo_log encher, será arquivado
em outro local do disco, e será feito uma reciclagem para o proximo grupo de redo_logs 
tomar a posição de grupo current (corrent).

- Vamos rodar este comando para ver onde estão sendo arquivados.

archive log list;

Database log mode              Archive Mode
Automatic archival             Enabled
Archive destination            USE_DB_RECOVERY_FILE_DEST
Oldest online log sequence     1
Next log sequence to archive   3
Current log sequence           3

A variável USE_DB_RECOVERY_FILE_DEST é uma variável de inicialização do Oracle que 
indica o local de destino 
para os arquivos de redo log arquivados. Essa variável costuma apontar para o 
Flash Recovery Area (FRA), 
que é um local gerenciado automaticamente pelo Oracle Database para armazenar backups, 
logs arquivados e outros arquivos relacionados à recuperação e flashback.

Para visualizar o conteúdo dessa variável, você pode consultar o dicionário de dados 
do Oracle 
usando uma consulta SQL para ver atualmente onde estao sendo gravados os arquives 
dos redo_logs. Aqui está um exemplo:

SELECT value FROM v$parameter WHERE name = 'db_recovery_file_dest';

VALUE
--------------------------------------------------------------------------------
c:\oracleflashbackdatabase

Verificar subdiretorios:

c:\oracleflashbackdatabase\ORCL\ARCHIVELOG

- Vai realizando backup destes arquivos para outro disco, fita ou nuvem.

Com o comando abaixo veremos o log onde os arquives foram salvos:

select name from v$archived_log;

NAME
--------------------------------------------------------------------------------
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000053_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000054_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000055_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000056_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000057_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000058_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000059_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000060_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000061_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000062_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000063_1143204761.0001

NAME
--------------------------------------------------------------------------------
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000064_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000065_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000066_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000067_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000068_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000069_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000070_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000071_1143204761.0001
C:\APP\ADMINISTRATOR\HOMES\ORADB21HOME1\RDBMS\ARC0000000072_1143204761.0001
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_03\O1_MF_1_71_LKRB76V6_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_1_LKT749C0_.ARC

NAME
--------------------------------------------------------------------------------
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_2_LKTRXQN3_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_1_LKTWWQND_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_2_LKTWWRZ7_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_3_LKTWWT9R_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_06\O1_MF_1_1_LKZNBCK4_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_06\O1_MF_1_2_LKZSJXF1_.ARC


- No exemplo acima, comecou inicialmente a guardar os arquives no mesmo path padrao 
e quando apontamos 
para copia do redo_log deveria
ficar em outro local, ou seja c:\oracle, ele arquivou o backup dos redo_logs 
em subdiretorios. 
Deverá copiar estes arquivos para nuvem ou fita

---------------------------

LAB

Vamos ver novamente qual o log file que é o corrente:

select group#, sequence#, status, members, archived from v$log;


    GROUP#  SEQUENCE# STATUS              MEMBERS ARC
---------- ---------- ---------------- ---------- ---
         1          1 INACTIVE                  1 YES
         2          2 INACTIVE                  1 YES
         3          3 CURRENT                   1 NO
         4          0 UNUSED                    2 YES
         5          0 UNUSED                    2 YES
         6          0 UNUSED                    2 YES
         7          0 UNUSED                    2 YES

Podemos forçar a reciclagem de forma manual para o Oracle, 
comecar a usar outro file e arquivar o file do grupo 3


select member, l.status from v$log l, v$logfile f where l.group# = 
 f.group# and l.status = 'CURRENT';

MEMBER                                                  STATUS
------------------------------------------------------- ----------------
C:\APP\ADMINISTRATOR\ORADATA\ORCL\REDO03.LOG            CURRENT

- Vamos rodar então:

alter system switch logfile;

- Veja que agora o grupo corrente é o 4 e o grupo 3 foi arquivado.

select group#, sequence#, status, members, archived from v$log;

    GROUP#  SEQUENCE# STATUS              MEMBERS ARC
---------- ---------- ---------------- ---------- ---
         1          1 INACTIVE                  1 YES
         2          2 INACTIVE                  1 YES
         3          3 ACTIVE                    1 YES
         4          4 CURRENT                   2 NO
         5          0 UNUSED                    2 YES
         6          0 UNUSED                    2 YES
         7          0 UNUSED                    2 YES

- e veja que o grupo 4 já tem alta redundancia de arquivos redo_log, 
sendo gravados nos 2 arquivos todas as transacoes de insert, update e delete, 
por exmplo:

Ainda não é o melhor dos mundos, porque este grupo, tem arquivos no mesmo disco.

select member, l.status from v$log l, v$logfile f where l.group# = 
 f.group# and l.status = 'CURRENT';

MEMBER                                                  STATUS
------------------------------------------------------- ----------------
C:\APP\ADMINISTRATOR\ORADATA\ORCL\GROUP1_MEMBER1.LOG    CURRENT
C:\APP\ADMINISTRATOR\ORADATA\ORCL\GROUP1_MEMBER2.LOG    CURRENT

Se formos no diretorio C:\ORACLEFLASHBACKDATABASE\ORCL\ARCHIVELOG 
vai ver que teremos files de archive.

E podemos confirmar:

select name from v$archived_log;

C:\ORACLE\ORCL\ARCHIVELOG\2023_10_03\O1_MF_1_71_LKRB76V6_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_1_LKT749C0_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_2_LKTRXQN3_.ARC

NAME
--------------------------------------------------------------------------------
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_1_LKTWWQND_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_2_LKTWWRZ7_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_04\O1_MF_1_3_LKTWWT9R_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_06\O1_MF_1_1_LKZNBCK4_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_06\O1_MF_1_2_LKZSJXF1_.ARC
C:\ORACLE\ORCL\ARCHIVELOG\2023_10_06\O1_MF_1_3_LL0BGO1L_.ARC

---------------------

O que é uma operação NOLOGGING?

Ao executar uma operação de gravação (fazer alterações em um banco de dados), 
o Oracle primeiro grava essas alterações em um redo log. 
Enquanto ocorrem as gravações do arquivo de dados, o Oracle grava os vetores de redo 
no log de redo, registrando as alterações feitas 
nos blocos de dados. Isso significa que, mesmo que seja encontrada corrupção no arquivo 
de dados, o banco de dados poderá 
ser recuperado com o último backup e as ações de redo armazenadas nos redo logs. 
Os logs de arquivo são cópias dos logs 
de redo 'completos' que preservam o histórico de alterações registrado no redo online. 
Geralmente são os logs de arquivo que são usados ​​para recuperação.

Uma operação NOLOGGING ocorre quando um usuário ou processo que faz alterações em um 
banco de dados Oracle solicita que suas alterações  
não  sejam registradas nos redo logs do Oracle. Existem razões válidas pelas quais 
isso pode ser desejável 
e é por isso que a Oracle permite esse comportamento. Por exemplo, um dos motivos é 
acelerar as operações 
durante um grande carregamento de dados em massa. Uma tabela pode ser declarada como 
NOLOGGING e, embora apenas 
algumas operações obedeçam a essa diretiva, ainda não é uma configuração recomendada 
para tabelas em um banco de dados de produção.

Deverá fazer backup antes e depois de operacoes com tabelas nologging se alterar 
esta opcao em ambiente de producao.


----------------

LAB

- aqui um macete para crar uma tabela com a estrutura de uma outra, mas sem dados.

alter session set container=ORCLPDB;

SELECT * FROM CLIENTE.CUSTOMER;

CREATE TABLE CLIENTE.tbnolog 
  AS  SELECT * FROM CLIENTE.CUSTOMER where 1=0;

select * from CLIENTE.tbnolog;
desc CLIENTE.tbnolog;

-- ALTERAR A TABELA PARA O ORACLE NAO SALVAR MAIS AS OPERACOES NO REDO_LOG
   E GRAVAR DIRETO NO DATAFILE FINAL.

alter table CLIENTE.tbnolog nologging;

e alterar a instrucao insercao para nao gerar log nos redo_logs
  
INSERT /*+ APPEND NOLOGGING */ 
  INTO CLIENTE.tbnolog 
    SELECT * FROM CLIENTE.CUSTOMER;
COMMIT;

SELECT * FROM  CLIENTE.tbnolog;

alter table  CLIENTE.tbnolog logging;

DROP TABLE CLIENTE.tbnolog;

Existem outras funcionalidades que voce poderá executar sem logar no redo_log:

    alter table...move partition
    alter table...split partition
    alter index...split partition
    alter index...rebuild
    alter index...rebuild partition
    create table...as select
    create index
    direct load with SQL*Loader
    direct load INSERT (using APPEND)

-- ------------------------FIM

