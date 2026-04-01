ORACLE FLASHBACK

O Oracle FLASHBACK e o "undo tablespace"

https://docs.oracle.com/cd/E11882_01/appdev.112/e41502/adfns_flashback.htm#ADFNS598

*** são conceitos relacionados no Oracle, mas têm finalidades diferentes.

- Undo Tablespace (Tablespace de Undo): É uma área no banco de dados Oracle onde as 
  operações de "rollback" e informações para suportar transações são armazenadas. 
  Quando você executa transações, como INSERT, UPDATE 
  ou DELETE, o Oracle mantém informações no undo tablespace para permitir que você   
  reverta (faça um rollback) dessas transações, se necessário. O undo tablespace também 
  é usado para dar suporte a recursos como consultas 
  usando queries de Flashback, que nos possibilita a executar queries para desfazer 
  o que foi feito, em termos de insert,delete e update.
  Ja vem ativado por padrao deste instalacao do Oracle.

- Flashback Archive: É uma funcionalidade que permite que você mantenha versões 
  históricas de dados em 
  tabelas específicas em seu banco de dados Oracle para reversão, ou mesmo reverter 
  alteração de estruturas em tabelas, e recuperar rapidamente tabelas e schema deletados
  e até mesmo recuperar o banco de dados, através de retenção das alteraçoes feitas em 
  termos de minutos até anos, sem uso dos recursos de backup e restore. 
  Para para isto precisa ser ativado.

DICA:
No desenvolvimento de aplicativos, você pode usar esses recursos de flashback 
COMO UMA FUNCIONALIDADE DO SOFTWARE para relatar dados históricos como uma auditoria
ou desfazer alterações incorretas. 

---

Vamos realizar alguns LABS para deixar nosso ambiente pronto para usar este recurso.

LAB

Execute as instrucoes abaixo como SYS ou DBA.

- Ative o ARCHIVELOG:

O comando ALTER DATABASE ARCHIVELOG é utilizado para colocar o banco de dados Oracle 
no modo de arquivamento de log. 
Quando o banco de dados está em modo de arquivamento de log, os logs de redo gerados 
são arquivados em vez de serem sobrescritos, 
permitindo a criação de backups consistentes e fornecendo uma maneira de recuperar 
o banco de dados até um ponto específico no tempo.

O Oracle Flashback Transaction Query, 
permite consultar transações passadas, estando o Oracle no modo ARCHIVELOG ou no modo 
NOARCHIVELOG, no entanto, para um uso mais eficiente do Flashback, 
é recomendável ter o modo ARCHIVELOG ativado. 

Quando o banco de dados está no modo ARCHIVELOG, os registros de redo_log gerados 
durante operações no banco de dados são arquivados em log files diferentes no disco. 
Esses logs podem ser usados pelo Flashback Transaction Query para recuperar informações 
em transações mais antigas com o uso de datas na query de busca.

sqlplus sys as sysdba
pass:oracle123

ALTER DATABASE ARCHIVELOG;

ERRO: ORA-01126: database must be mounted in this instance and not open 
in any instance
01126. 00000 -  "database must be mounted in this instance and not open in any instance"

O erro ORA-01126 ocorre quando você tenta alterar um banco de dados Oracle para o 
modo ARCHIVELOG enquanto o banco de dados está em uso ou aberto em alguma instância. 

O modo ARCHIVELOG permite o arquivamento de logs de transação, 
o que é necessário para backups online e recuperação ponto a ponto, que ainda 
iremos ver nas aulas sobre backup/recovery.

Ainda, pela documentacao, precisamos ativar o modo de uso do arquivamento dos log 
para flashback.

ENTAO, ATIVAR O ARQUIVAMENTO DO LOG ºE ALGO MUITO IMPORTANTE PARA ENTRAR COM BANCO
ORACLE EM PRODUCAO.

SELECT log_mode FROM v$database;

LOG_MODE
------------
NOARCHIVELOG

Para corrigir esse erro e alterar o banco de dados para o modo ARCHIVELOG, 
você deve seguir estas etapas:

IMPORTANTE: Certifique-se de que você está executando essas etapas com cuidado.
Recomenda-se fazer backup do banco de dados antes de realizar essas operações. 
Iremos ver esta etapa de backup ainda.

1. Verifique o Status do Banco de Dados:

Verifique o status atual do seu banco de dados para garantir que ele não esteja aberto 
ou em uso por outras instâncias. 
Você pode usar o seguinte comando para verificar o status do banco de dados:

SELECT name, open_mode FROM v$database;

NAME      OPEN_MODE
--------- --------------------
ORCL      READ WRITE

ESTÁ ABERTO PARA LEITURAS E GRAVAÇÕES.

2. Monte o Banco de Dados apenas para quem tem alto privilegio ter acesso para 
alteracoes mais complexas em nivel de arquitetura:

Como o banco de dados está aberto para leitura e gravacao, você deve desligá-lo 
e montá-lo novamente em modo "MOUNT". 

-- Feche o banco de dados
SHUTDOWN IMMEDIATE; 

-- Coloque o banco de dados Oracle em modo "MOUNT". Nenhum user tem acesso, apenas voce 
com privilegio de DBA ou SYS/SYSTEM.

STARTUP MOUNT;      

SELECT name, open_mode FROM v$database;

NAME      OPEN_MODE
--------- --------------------
ORCL      MOUNTED


3. Altere o Modo de Arquivamento:

Com o banco de dados montado, você pode alterar o modo de arquivamento 
para ARCHIVELOG usando o comando ALTER DATABASE:

ALTER DATABASE ARCHIVELOG;

SELECT log_mode FROM v$database;

LOG_MODE
------------
ARCHIVELOG

4. Abra o Banco de Dados Oracle:

Após alterar o modo de arquivamento, você pode abrir o banco de dados novamente:

ALTER DATABASE OPEN;

SELECT name, open_mode FROM v$database;

NAME      OPEN_MODE
--------- --------------------
ORCL      READ WRITE

-----

5. Ativar o recurso suplementar de log dos dados:

ALTER DATABASE ADD SUPPLEMENTAL LOG DATA;

O comando ALTER DATABASE ADD SUPPLEMENTAL LOG DATA é utilizado para ativar o log de 
informações adicionais (suplementar).
No contexto da Oracle Flashback Transaction query, o uso do log suplementar pode ser 
significativo. O Oracle Flashback Transaction Query, 
por exemplo, permite que você veja versões anteriores dos dados em uma tabela. 
Se o log suplementar estiver ativado, 
ele ajuda a garantir que todas as mudanças em termos de dados nas tabelas sejam 
registradas.

Quando o log suplementar está ativado, o Oracle registra informações adicionais, 
como as colunas afetadas, 
ao realizar operações DML (Data Manipulation Language) como INSERT, UPDATE e DELETE nas 
tabelas.
O log suplementar é essencial para garantir que todas as mudanças nos dados das tabelas 
sejam devidamente registradas, 
especialmente em cenários em que é crucial rastrear todas as alterações.

Esta ativacao tera impacto tambem para que todas as colunas de tabelas sejam
replicadas para outra instalacao Oracle e pode ser configurada em nivel de banco de dados
ou tabelas.

Impacto no Desempenho:

Ativar o log suplementar pode ter um impacto no desempenho, pois aumenta a quantidade 
de informações que o Oracle 
precisa registrar. No entanto, esse impacto é muitas vezes justificado pela 
necessidade de rastrear com precisão as mudanças nos dados.

6. Criando UM ARQUIVO PARA FLASHBACK 

O comando CREATE FLASHBACK ARCHIVE é usado no Oracle para criar um arquivo de flashback 
(flashback archive). 
Um arquivo de flashback é uma estrutura de banco de dados (container) especializada que 
permite reter e consultar dados históricos em um banco de dados Oracle por minutos até 
anos.
A principal finalidade de um arquivo de flashback é manter um histórico de versões de 
linhas de dados em TABELAS ESPECIFICAS ou mesmo da mudança das tabelas, historico de
delecao de tabelas, e até mesmo do banco de dados. 

DICA: o ideal inclusive para performance é criar este tablespace para o flashback em 
um disco diferente do tablespace permanente para armazenar os dados da tabela real.

*** Quando você cria um "Flashback Archive" no Oracle, você aponta para um 
"tablespace permanente,".

OS RECURSOS DE FLASHBACK PODEM SER USADOS PARA VERIFICAR OU MESMO DESFAZER DELECOES 
EM TABELAS, ALTERACAO DE ESTRUTURA DE TABELAS, DE DADOS, OU MESMO DESFAZER O QUE FOI 
FEITO EM NIVEL DE BANCO DE DADOS,
E ESSAS ALTERACOES PODEM SER MANTIDOS DESDE MINUTOS ATÉ ANOS, FACILMENTE EM UM DISCO 
E PREVE UMA RECUPERAÇÃO DE UMA FORMA MUITA MAIS RÁPIDA DO QUE SE TIVESSE
QUE ENVOLVER RECUPERAR DE BACKUPS.

É UM DOS RECURSOS MAIS IMPORTANTES E UM DIFERENCIAL DA ORACLE EM RELACAO A OUTROS 
BANCOS DE DADOS, COMO SQL SERVER, MYSQL, ETC

LAYOUT DO COMANDO:
CREATE FLASHBACK ARCHIVE archive_name
   TABLESPACE tablespace_name
   RETENTION [MIN | HOURS | DAYS | MONTHS | YEARS] retention_period;

- VAMOS AGORA CRIAR UM ARQUIVO DE FLASHBACK PARA GUARDAR HISTORICO DE 2 DIAS DE 
TRANSACAO, DENTRO DE UM NOVO TABLESPACE PERMANENTE, PREFERENCIALMENTE EM OUTRO DISCO.

- Vamos criar um diretorio na vm: 
c:`\oracle

CREATE TABLESPACE my_tablespace_FB DATAFILE 'c:\oracle\datafile_FB.dbf' 
SIZE 200M AUTOEXTEND ON NEXT 10M MAXSIZE UNLIMITED;

CREATE FLASHBACK ARCHIVE archive_name_FB TABLESPACE my_tablespace_FB 
  RETENTION 2 DAY;

- Para ver o flashback criado e dados do parametro retencao e data da ultima vez que 
ocorreu o purge:

SET LINES 3000
SET PAGES 1000
COLUMN FILE_NAME FORMAT A50

SELECT FLASHBACK_ARCHIVE_NAME,RETENTION_IN_DAYS,CREATE_TIME,LAST_PURGE_TIME 
  FROM DBA_FLASHBACK_ARCHIVE;

- Se quisermos alterar a retençao por exemplo para 4 dias.

alter flashback archive ARCHIVE_NAME_FB modify retention 4 day;

SELECT FLASHBACK_ARCHIVE_NAME,RETENTION_IN_DAYS,CREATE_TIME,LAST_PURGE_TIME 
  FROM DBA_FLASHBACK_ARCHIVE;

você precisa habilitar a Recovery Area no seu banco de dados Oracle antes de ativar 
o flashback. Você pode fazer isso configurando o parâmetro 
DB_RECOVERY_FILE_DEST_SIZE para definir o tamanho da área de recuperação.

SHOW PARAMETER DB_RECOVERY_FILE_DEST;

No seu estara assim:

NAME                                 TYPE        VALUE
------------------------------------ ----------- ------------------------------
db_recovery_file_dest                string
db_recovery_file_dest_size           big integer 0

VAMOS CRIAR ESTA AREA NO DISCO PARA ARMAZENAR OS FLASHBACKS LOGS
Para configurar o parâmetro DB_RECOVERY_FILE_DEST_SIZE no Oracle, você pode seguir 
estas etapas:

Por exemplo, para configurar uma área de recuperação de 400 MB, você pode usar:
EXEMPLO:ALTER SYSTEM SET DB_RECOVERY_FILE_DEST_SIZE = <tamanho_em_MB|GB>;

Vamos definir area de 400Mybtes.
ALTER SYSTEM SET DB_RECOVERY_FILE_DEST_SIZE = 400M;

Você também precisa especificar o diretório de destino para a área de recuperação. 
Você pode fazer isso usando o parâmetro DB_RECOVERY_FILE_DEST:

Vamos criar diretorio c:\oracle\fast_recovery_area

ALTER SYSTEM SET DB_RECOVERY_FILE_DEST = 'c:\oracle\fast_recovery_area';

SHOW PARAMETER DB_RECOVERY_FILE_DEST;

Se quiser conferir a retencao:
SHOW PARAMETER DB_FLASHBACK_RETENTION_TARGET;

Checar se o arquivo log list esta habilitado
Archive log list;

VAMOS AGORA ATIVAR O FLASHBACK NO CDB

select flashback_on from v$database;
Vamos ativar 

alter database flashback on;
select flashback_on from v$database;

Para desabilitar e deletar os files de log do flashback
alter database flashback off;

VAMOS DEIXAR ATIVO
alter database flashback on;
select flashback_on from v$database;

- JÁ VIMOS ALGUMAS VEZES OS COMANDOS PARA VERMOS OS TABLESPACES, MAS SE QUISERMOS VER 
  ESTA E OUTRAS INFORMACOES PELO SQL DEVELOPER:

1. CURIOSIDADE
Abra o SQL Developer.

1.1 Va no MENU VIEW e ative a opcao DBA. Selecione o botao MAIS VERDE 
    e selecione conexaoSYS

2. Na janela principal do SQL Developer, na parte esquerda, você verá uma guia 
chamada "Connections" (Conexões). 

3. Você verá várias pastas, incluindo uma chamada 
"Storage" (Armazenamento). Expanda a pasta "Storage".

4. Você verá uma lista de opções, incluindo "Tablespaces". Clique com o botão direito 
   do mouse em "Tablespaces" e selecione "Refresh" (Atualizar) para garantir que a 
  lista esteja atualizada.

5. A lista de tablespaces disponíveis para a conexão do banco de dados será exibida. 
   Você pode expandir cada tablespace para ver detalhes, como o nome, tamanho, 
   espaço livre e assim por diante.

-----------------------------------------------------------------------------------------

LAB

Se mantenha conectado no SQL DEVELOPER e execute os 
seguintes passos:

- Vamos criar um novo user/SCHEMA

alter session set container=ORCLPDB;

create user SCOTT identified by tiger default tablespace users quota unlimited on users; 

- Vamos dar permissão de conexao no banco de dados Oracle e permissão para criar tabelas, 
  procedimentos, funções e outros objetos do banco de dados 
  no seu próprio tablespace.

grant connect,resource to scott; 

- Vamos dar ao usuário "scott" permissao para selecionar informações de qualquer 
transação no banco de dados. 
Isso significa que o usuário pode consultar informações sobre transações em andamento 
ou passadas em todo o banco de dados, independentemente do proprietário da transação.
Conceder o privilégio SELECT ANY TRANSACTION pode ser útil em cenários específicos em 
que um user especifico precisa 
de acesso a informações detalhadas sobre as transações que ocorrem no banco de dados, 
independentemente do esquema ou proprietário da transação.

grant select any transaction to scott; 

- Vamos conceder ao usuário "scott" o privilégio de executar (invocar) procedimentos, 
no pacotes do Oracle chamados dbms_lock. 
O pacote dbms_lock é utilizado para gerenciar bloqueios em um banco de dados Oracle. 
Conceder esse privilégio permite que o usuário scott execute os procedimentos e funções 
contidos no pacote dbms_lock, como adquirir, liberar e manter bloqueios no banco de 
dados.
Esse pacote, dbms_lock, é utilizado para gerenciar bloqueios no banco de dados, 
permitindo que os desenvolvedores controlem o acesso concorrente aos recursos do 
banco de dados, como tabelas ou linhas específicas.

grant execute on dbms_lock to scott;  

-----------------------------------------------------------------------

LAB

- Agora, vamos nos conectar pelo sqldeveloper com o usuário scott:

Vamos nos conectar no SQL DEVELOPER COMO scoot para rodar o bloco abaixo:

user: scott
pass: tiger
Hostname: winvmoracle
Port: 1521
SID: orcl

- Vamos criar uma tabela para teste

create table t1 (id number);

- E vamos criar uma PK pelo campo id.

ALTER TABLE T1
ADD CONSTRAINT pk_T1_id PRIMARY KEY (ID);

- Vamos realizar alguma operacoes nesta tabela:

Marque todo o bloco abaixo no sql developer, e rode:

-- -----------------------

set time on

insert into t1 values (8); 
exec dbms_lock.sleep(10); 
commit;   

update t1 set id = 10;   
exec dbms_lock.sleep(10);
commit; 

delete from t1;   
exec dbms_lock.sleep(10);
commit;  

set time off

-- ---------------------

OBS: Repare na aba inferior statements, que está aparecendo cada etapa que está rodando 
e o tempo em milisseconds.
10.000 siginifica 10 segundos, que é o tempo que mandamos o ORACLE, esperar para rodar 
a proxima instrucao (insert, commit, updates, delete).

Algumas informacoes:

SET TIME ON: Ativa a exibição de informações de tempo (timestamps) ao lado da saída das 
instruções SQL. 
Isso permite que você veja quanto tempo cada instrução leva para ser executada.

EXEC DBMS_LOCK.SLEEP(10);: Executa a função DBMS_LOCK.SLEEP(10) do pacote DBMS_LOCK. 
Essa função faz com que a sessão atual aguarde por 10 segundos antes de continuar.

SET TIME OFF: Desativa a exibição de informações de tempo.


---------------------

- AGORA VAMOS RODAR ESSE COMANDO PARA VERMOS O VERSIONAMENTO DAS LINHAS DA TABELA T1, 
CONFORME SELECT ABAIXO:

REPARE QUE ESTAMOS APONTANDO PARA A TABELA T1.

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from t1 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

VERSIONS_STARTTIME: A data e a hora que a linha foi criada. Identifica o momento em que 
os dados tiveram pela primeira vez os valores refletidos na versão da linha.

VERSIONS_ENDTIME: Se estiver NULL, é porque este valor está corrente na tabela real no 
momento da consulta ou foi deletada, mas se já tiver uma data, é porque aquele valor 
já foi substituido por outro valor.

- Vamos ver os valores na tabela real.
select * from t1;

Vamos rodar mais:

insert into t1 values (4); 
exec dbms_lock.sleep(3); 
commit; 

insert into t1 values (5); 
exec dbms_lock.sleep(3); 
commit; 

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from t1 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

VERSIONS_STARTTIME: A data e a hora que a linha foi criada. Identifica o momento em que 
os dados tiveram pela primeira vez os valores refletidos na versão da linha.

VERSIONS_ENDTIME: Se estiver NULL, é porque este valor está corrente na tabela real no
 momento da consulta ou foi deletada, 
mas se já tiver uma data, é porque aquele valor já foi substituido por outro valor.

- Vamos ver os valores na tabela real.
select * from t1;

 DELETE FROM T1 WHERE ID = 4;
 COMMIT;

 select * from t1;

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from t1 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

UPDATE T1 SET ID =15 WHERE ID =5;
COMMIT;

 select * from t1;

insert into t1 values (50); 
commit; 

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from t1 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

GUARDE O VALOR DA COLUNA xid

- Pela resposta, como as colunas estao null, vai perceber que na tabela agora, se der 
um select nao vai mais existir o codigo 4 porque foi deletado, e existira apenas o 
codigo 50 que foi inserido
e o codigo 15, que era antes codigo 5.

 select * from t1;
50
15

---------------------------------------------------------------------------------------------

LAB

Use o Oracle Flashback Transaction Query para desfazer operacoes que foram executadas 
de forma equivocadas no banco de dados em um determinado intervalo de tempo.

A coluna UNDO_SQL mostra o código SQL que é o oposto lógico da operação DML executada 
pela transação já comitada. Geralmente você pode usar esse código para reverter as 
etapas lógicas executadas durante a transação. (EX: INSERT X DELETE)

Exemplo:
Esta instrução consulta a FLASHBACK_TRANSACTION_QUERY em busca de informações da 
transação, incluindo o ID da transação, a operação, os SCNs de início e término da 
operação e o código SQL que mostra o oposto lógico da operação:

EXPLICACAO SOBRE SCN:
SCN, ou "System Change Number" (Número de Mudança do Sistema), é um identificador único 
atribuído a uma transação no Oracle Database. 
Cada vez que uma transação faz uma mudança no banco de dados, o SCN é incrementado, 
permitindo que o Oracle rastreie a ordem em que as 
mudanças ocorreram. 

Vamos pegar o ultimo xid 010004004B050000 que inseriu ID=50.
ATENCAO: No meu caso, agora neste laboratório e no seu caso, o codigo será diferente. 
Pegue do seu.

SELECT xid, operation, start_scn, commit_scn, logon_user, undo_sql
FROM flashback_transaction_query
WHERE xid = HEXTORAW('0A00100094060000');

Gerou como resultado:

delete from "SCOTT"."T1" where ROWID = 'AAATZqAAHAAAAIWAAA';

ATENÇÃO, PEGUE O SEU ROWID, PORQUE SERÁ DIFERENTE DO MEU

Vamos rodar este comando para ver a situacao atual:

select * from t1;

 Agora vamos rodar: 
   delete from "SCOTT"."T1" where ROWID = 'AAATZqAAHAAAAIWAAA'; 
    commit;

 e vamos ver se vai deletar exatamente o id 50, que foi inserido e queremos reverter 
a insercao, com a delecao.
 
select * from t1;

- Vamos ver novamente que vai aparever o comando delete no versionamento:

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from t1 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

GUARDE O VALOR DA COLUNA xid

- Vamos pegar o ultimo xid que deletou o id 50 e vamos pedir para recriar 
a operacao oposta para recuperar este dados deletado:

SELECT xid, operation, start_scn, commit_scn, logon_user, undo_sql
FROM flashback_transaction_query
WHERE xid = HEXTORAW('080000008A040000');

ATENCAO: PEGUE O SEU XID, DO SELECT ANTERIOR REFERENTE AO ULTIMO COMANDO DELETE.

insert into "SCOTT"."T1"("ID") values ('50');

- Agora vamos rodar novamente para recuperar um dado deletado por algum erro:

insert into "SCOTT"."T1"("ID") values ('50');
commit;

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from t1 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

select * from  t1;

E ASSIM, PODEREMOS RECUPERAR DADOS PERDIDOS, ALTERADOS OU INSERIDOS ERRADAMENTE, 
SEM PRECISAR VOLTAR BACKUP, PELO PERIODO DE RETENCAO DEFINIDO.

--------------------------------------------------------------------------------------------------

Vamos nos conectar no SQL DEVELOPER COMO scoot para rodar o bloco abaixo:

user: scott
pass: tiger
Hostname: winvmoracle
Port: 1521
SID: orcl

DICA: 

PODE OCORRER, DE TER RODADO UM GRANDE PROCESSO DE ALTERACAO, E ESTE PROCESSO PODERIA 
ESTAR DENTRO DE UM BEGIN  ... COMMIT

- Vamos criar uma tabela para teste

create table t2 (id number);

- E vamos criar uma PK pelo campo id.

ALTER TABLE T2
ADD CONSTRAINT pk_T2_id PRIMARY KEY (ID);

- Vamos realizar alguma operacoes nesta tabela:


EXEMPLO:


insert into t2 values (400); 
commit;

select * from t2;

DECLARE
  v_error_message VARCHAR2(4000);
BEGIN 
  SAVEPOINT start_transaction;  -- Inicia um ponto de salvamento para a transação

insert into t2 values (500); 
insert into t2 values (600); 
insert into t2 values (700); 
DELETE FROM T2 WHERE ID = 500;
UPDATE T2 SET ID = 800 WHERE ID =700;

  -- Commit da transação se tudo der certo
  COMMIT;

EXCEPTION 
  WHEN OTHERS THEN -- Isso trata qualquer erro não tratado anteriormente.
    v_error_message := SQLERRM;  -- Obtém a mensagem de erro do Oracle
    ROLLBACK TO SAVEPOINT start_transaction;  -- Desfaz a transação até o ponto de salvamento
    DBMS_OUTPUT.PUT_LINE('Erro: ' || v_error_message);  -- Exibe a mensagem de erro
END;
/

select * from t2;

SE REALIZAR UMA BUSCA COM O SELECT ABAIXO LENDO UMA DE SUAS TABELAS com o uso da tabela 
interna versions, IRÁ TRAZER UMA LISTA DE COMANDOS COM O MESMO XID, 
SUPONDO 0100180051050000.

NESTE CASO, PODERA RODAR OS COMANDOS ABAIXO, PARA TRAZER A LISTA DE EXECUCAO JA NA 
ORDEM CERTA PARA SEREM RODADOS PARA DESFAZER TODOS OS COMANDOS
DE DENTRO DO BLOCO.

EXEMPLO

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from t2 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

REPARE QUE O XID é unico para o insert que ocorreu fora do bloco, 
e igual para os processos que ocorreram dentro do bloco.

22-APR-24 02.29.49.000000000 PM		030016007D040000	INSERT	400
22-APR-24 02.30.40.000000000 PM		09000B0097040000	INSERT	800
22-APR-24 02.30.40.000000000 PM		09000B0097040000	INSERT	600

SE QUISERMOS DESFAZER TODOS OS PROCESSOS COMITADOS QUE FORAM REALIZADOS DENTRO
DO BLOCO, BASTA RODAR:

SELECT undo_sql
FROM flashback_transaction_query
WHERE UNDO_SQL IS NOT NULL
AND xid = HEXTORAW('09000300A1040000');

Bastaria agora pegar esta lista, rodar e dar um commit depois, para desfazer 
o que foi feito.

update "SCOTT"."T2" set "ID" = '700' where ROWID = 'AAATI/AAMAAAAElAAD';
insert into "SCOTT"."T2"("ID") values ('500');
delete from "SCOTT"."T2" where ROWID = 'AAATI/AAMAAAAElAAD';
delete from "SCOTT"."T2" where ROWID = 'AAATI/AAMAAAAElAAC';
delete from "SCOTT"."T2" where ROWID = 'AAATI/AAMAAAAElAAB';

COMMIT;

select * from t2;
--------------------------------------------------------------------------------------------------

LAB

Se quiser verificar quais foram as operacoes executadas, dentro de um periodo de tempo 
estipulado, basta alterar a faixa de datas/minutos/segundos abaixo: 
TO_TIMESTAMP('2022-09-20 03:09:53' e '2024-09-22 03:11:53'

SELECT versions_starttime stime,
       versions_endtime endtime,  
       versions_xid xid,  
       CASE  
          WHEN versions_operation = 'I' THEN  'INSERT' 
          WHEN versions_operation = 'U' THEN  'UPDATE' 
          WHEN versions_operation = 'D' THEN  'DELETE' 
       END AS operation,
       id 
FROM t2 versions BETWEEN TIMESTAMP MINVALUE AND MAXVALUE 
WHERE (versions_operation = 'I' OR versions_operation = 'U' OR versions_operation = 'D')
      AND (versions_starttime >= TO_TIMESTAMP('2022-09-20 03:09:53', 'YYYY-MM-DD HH24:MI:SS.FF')
      AND versions_starttime <= TO_TIMESTAMP('2024-09-22 03:11:53', 'YYYY-MM-DD HH24:MI:SS.FF'))
ORDER BY stime;

---------------------------------------------------------------------------------------------------

VAMOS VER COMO SERIA COM UMA TABELA COM MAIS DE 1 COLUNA

LAB

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from SCOTT.t2 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

SELECT * FROM T2;

-- Adicionar uma coluna 'nome' à tabela t2

ALTER TABLE SCOTT.t2
ADD (nome CHAR(40));

-- Inserir quatro registros na tabela t2 com a nova coluna
INSERT INTO SCOTT.t2 (id, nome) VALUES (1, 'Sandro');
INSERT INTO SCOTT.t2 (id, nome) VALUES (2, 'Maria');
INSERT INTO SCOTT.t2 (id, nome) VALUES (3, 'Joao');
INSERT INTO SCOTT.t2 (id, nome) VALUES (4, 'Ana');
COMMIT;

SELECT * FROM T2;

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from SCOTT.t2 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

-Vamos alterar os dados de duas colunas 

UPDATE t2
SET id = 6, nome = 'Sandro Servino'
WHERE id = 1;
commit;

SELECT * FROM T2;

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from SCOTT.t2 versions between timestamp minvalue and maxvalue 
 where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

-- Agora vamos desfazer o UPDATE

Vimos no select anterior que o XID=05000F009D080000
ATENÇÃO: O XID VAI ESTAR DIFERENTE, PEGAR O XID CORRETO.

- E agora se quisermos desfazer o UPDATE?

SELECT xid, operation, start_scn, commit_scn, logon_user, undo_sql
FROM flashback_transaction_query
WHERE xid = HEXTORAW('0A000100AF060000');

ATENCAO: ALTERAR O XID

Pegar comando da coluna: UNDO_SQL
update "SCOTT"."T2" set "ID" = '1', "NOME" = 'Sandro' where ROWID = 'AAATZ2AAHAAAAJWAAA';

-- VAMOS RODAR ENTAO

update "SCOTT"."T2" set "ID" = '1', "NOME" = 'Sandro' where ROWID = 'AAATZ2AAHAAAAJWAAA';
COMMIT;

SELECT * FROM T2;

select versions_starttime stime, 
 versions_endtime endtime,  
 versions_xid xid,  
 case  
    when versions_operation = 'I' then  'INSERT' 
    when versions_operation = 'U' then  'UPDATE' 
    when versions_operation = 'D' then  'DELETE' 
 end as operation, id 
 from SCOTT.t2 versions between timestamp minvalue and maxvalue 
-- where versions_operation = 'I' or versions_operation = 'U' or versions_operation = 'D'
 order by stime; 

---------------------------------------------------------------------------------------

LAB

Vamos ver alguns comandos interessantes que poderá usar para desfazer algo que foi feito.

SELECT * FROM scott.T2;

1	Sandro                                  
2	Maria                                   
3	Joao                                    
4	Ana  

delete from scott.T2 where id = 2 or id =3; 
commit;

SELECT * FROM scott.T2;

1	Sandro                                  
4	Ana                                     

OBS: Estou dando um exemplo simples, mas isto poderia ter ocorrido com milhoes de 
registros deletados por um erro do dba e ai teria que explicar
para seu chefe, teria que voltar o backup full e todos os backups de log, até chegar 
ao segundo anterior exato para recuperar toda a tabela, mas
enquanto isto, o banco estaria no ar e outras operacoes estaria ocorrendo. Teria dois 
caminhos para recuperar através do backup. Voltar todo o schema
ou apenas esta tabela, de qualquer forma o tempo seria grande em comparacao ao que 
iremos fazer para recuperar usando o flashback, e se por algum
azar seu, tivesse problema de backup, ai já sabe o risco que iria correr.

Voce sabe que acabou de fazer, então poderia rodar este comando para verificar como os 
dados estavam nesta tabela há 1 minuto, ou x minutos atras. No caso abaixo coloquei 
15 minutos atrás.

SELECT * FROM scott.T2 as of timestamp sysdate - 15/1440;

1	Sandro                                  
2	Maria                                   
3	Joao                                    
4	Ana  

AS OF TIMESTAMP SYSDATE - 15/1440: Aqui está a parte relacionada ao Flashback. 
O AS OF TIMESTAMP é usado para consultar o estado da 
tabela em um ponto específico no tempo. SYSDATE é a função que retorna a data e hora 
atuais, e - 15/1440 subtrai 15 minutos do timestamp atual.

SYSDATE - 15/1440 significa "15 minutos atrás a partir do tempo atual". A razão para 
dividir por 1440 é 
converter 15 minutos para dias, pois SYSDATE retorna a data e hora completa, 
e a unidade de medida padrão para a diferença de tempo em AS OF TIMESTAMP é em dias.
Um dia tem 1440 minutos.

E agora, como podemos de uma forma simples pegar a diferenca do que estava há 15 minutos
 atras, que deletamos e incluir na tabela 
novamente de uma forma simples e rápida. Isto pode ser feito, independente de serem 
2 registros ou milhoes e pode ser a diferenca
de se manter no emprego como DBA. THANKS ORACLE :)

E DE ONDE VIERAM ESSES DADOS DELETADOS E JÁ CONFIRMADOS? 
DO UNDO TABLESPALCE. POR PADRAO, MESMO SEM ATIVAR NADA DO FLASHBACK ARQUIVE, 
A QUERY QUE VIMOS, BUSCA DADOS DO UNDO TABLESPACE.

DICA: SE TRABALHA EM UM AMBIENTE QUE TEM MUITO ESPACO EM DISCO LIVRE PARA 
UNDO TABLESLACE, CONSEGUE MONITORAR OS ESPACOS LIVRES CONSTANTEMENTE
E GOSTARIA DE SE PROTEGER AINDA MAIS, PODERÁ MUDAR O TEMPO DE RETENÇÃO PARA 
POR EXEMPLO 2 DIAS, 1 SEMANA E MUDAR O PADRAO DE NOGUARANTEE PARA GUARANTEE, 
E DEIXAR EM AUTOEXTEND O UNDO TABLESPACE. (JA VIMOS COMO FAZER ISTO)

MAS, vamos agora ver como podemos recuperar estas linhas deletadas rapidamente:

SELECT * FROM scott.T2 as of timestamp sysdate -10/1440
minus
SELECT * FROM scott.T2;

obs: repare que é um comando só, por isto o primeiro select não tem ; no final, senão 
daria erro, e iria executar só o ultimo select
e mudei para os ultimos 35 minutos, mas poderia deixar 15 minutos.

Como resultado, este bloco trouxe exatamente o que foi deletado:

2	Maria                                   
3	Joao   

E AGORA, COMO VAMOS INSERIR ESTES DOIS REGISTROS NOVAMENTE NA TABELA?

insert into scott.T2
SELECT * FROM scott.T2 as of timestamp sysdate -10/1440
minus
SELECT * FROM scott.T2;

commit;

E VAMOS VER COMO FICOU A TABELA RECUPERADA, SEM PRECISARMOS VOLTAR BACKUP:

SELECT * FROM scott.T2;

1	Sandro                                  
4	Ana                                     
2	Maria                                   
3	Joao  

----------------------------------------------------------------------------------------------

LAB

alter session set container=ORCLPDB;

Imagine a situacao que houve no seu schema uma série de alteracoes em tabelas e que 
voce queria apenas voltar a tabela inteira como estava há algum tempo atras:

Vamos simular então os comandos que poderiam ter ocorrido em seu ambiente de producao, 
via execucao de scripts diretamente no schema ou via uma aplicacao.

SELECT * FROM scott.T2;
delete from scott.T2;
INSERT INTO SCOTT.t2 (id, nome) VALUES (1, 'MARIO');
INSERT INTO SCOTT.t2 (id, nome) VALUES (2, 'JOANA');
COMMIT;

INSERT INTO SCOTT.t2 (id, nome) VALUES (3, 'PLINIO');
INSERT INTO SCOTT.t2 (id, nome) VALUES (4, 'JULIO');
COMMIT;

SELECT * FROM scott.T2;   

---

ATIVE A OPCAO QUE POSSIBILTE A MOVIMENTACAO DE LINHAS DENTRO DA TABELA

O MOVIMENTO DE LINHA é necessário para as seguintes operações:

Mover linhas entre partições (tabelas particionadas)
Flashback de tabelas
Reduzir tabelas (compacto, cascata, normal)

ALTER TABLE scott.T2 ENABLE ROW MOVEMENT;                                                                                   

DICA: A PROPRIA APLICACAO, PODERIA TER UMA FUNCIONALIDADE DE REVERTER UMA TABELA, 
É CLARO DE FORMA CONTROLADA COM USUARIOS COM ESTE PRIVILEGIO NA APLICACAO.
A APLICACAO PODERIA CHAMAR A MESMA QUERIE ABAIXO:

flashback table scott.T2 to timestamp sysdate - 15/1440;

ou

FLASHBACK TABLE scott.T2
  TO TIMESTAMP (SYSTIMESTAMP - INTERVAL '20' minute);

ou com forma abaixo que é mais precisa

FLASHBACK TABLE scott.T2
 TO TIMESTAMP TO_TIMESTAMP('2024-04-24 19:12:54', 'YYYY-MM-DD HH24:MI:SS');


SE RODAR E RECEBER ESTE ERRO

ERROR at line 1:
ORA-00604: error occurred at recursive SQL level 1
ORA-25153: Temporary Tablespace is Empty

VEJA O TEMPORARY TABLESPACE E AUMENTE O TAMAMHO COM ALTER E RESIZE COMO JA FIZEMOS
OU CRIE UM NOVO E DEFINA ESTE NOVO COMO O DEFAULT.

SELECT * 
  FROM DATABASE_PROPERTIES WHERE PROPERTY_NAME LIKE '%TABLESPACE%';

CREATE TEMPORARY TABLESPACE NEWTEMP2
    TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\NEWTEMP2.DBF' SIZE 200M
    AUTOEXTEND ON NEXT 50M MAXSIZE unlimited;

alter database default temporary tablespace NEWTEMP2;

AGORA RODE NOVAMENTE

FLASHBACK TABLE scott.T2
  TO TIMESTAMP (SYSTIMESTAMP - INTERVAL '1' minute);

OBS: Durante uma operação Oracle Flashback Table, o Oracle Database adquire bloqueios 
DML exclusivos em todas as tabelas especificadas na lista Flashback. 
Esses bloqueios impedem qualquer operação nas tabelas enquanto elas 
retornam ao estado anterior.

Não houve necessidade de commit após flashback, porque na altura que foi executado 
os inserts há 5 minutos atras, já tinha sido
garantido o commit;

Nos meus labs, devido a construção e alguns erros, precisei colocar um periodo maior, 
mas talvez durante a apresentação, terei que mudar para
tempo menor, ou mesmo voce para verificar os dados no momento correto. 
NA VIDA REAL, O TEMPO CORRETO É IMPORTANTE E MUITAS VEZES VAI PRECISAR
PERGUNTAR PARA QUEM RODOU, QUE HORA E MINUTO QUE FEZ ESTA OPERACAO, OU SE TIVER 
AUDIT LIGADO, VAI TER QUE VER NO LOG DA AUDITORIA, QUE IREMOS
VER DEPOIS NO CURSO, POR ISTO, EM AMBIENTE DE PRODUCAO, É IMPORTANTE DEIXAR LIGADO
 O LOG DE AUDITORIA DO ORACLE, QUE VAI TRAZER QUANDO EXATAMENTE
UM COMANDO FOI RODADO COM SUCESSO, QUAL COMANDO E PRINCIPALMENTE QUEM RODOU.                                 

Depois de ter recuperado os dados, poderá desabilitar este recurso novamente 
desta tabela:

ALTER TABLE SCOTT.T2 DISABLE ROW MOVEMENT;

OBS:
O movimento ativado de linha permite que as linhas se movam entre partições, 
CASO TENHA CRIADO PARTICAO POR ALGUMA COLUNA NA TABELA,
mas isso pode afetar algumas operações, dependendo do design da tabela, 
POR ISTO O DEFAULT É DISABLE. PRETENDO FALAR SOBRE E MOSTRAR COMO PODEREMOS PARTICIONAR
TABELAS NO ORACLE, NA SESSÃO SOBRE PERFORMANCE.

Este recurso, de ATIVAR O movimento de linhas pode ser executado quando tentar 
movimentar linhas entre particoes diferentes de uma tabela 
OU caso alguém tenha tentado atualizar a coluna da chave de partição 
E APARECA O ERRO ORA-14402, mas pode ou não aparecer este erro, em tabelas particionadas, o que não é o padrao.
Ai voce ativa a movimentacao de linhas entre particoes, realiza a movimentacao 
dos dados de uma particao para outra, e depois desativa novamente.
http://www.dbarepublic.com/2016/06/enable-row-movement_9.html


-------------------------------------------------------------------------------------------------------

LAB

Vamos ver outro recurso poderoso do flashback.

Acesse o Oracle pelo sqlplus como sysadmin.

sqlplus sys as sysdba
pass:oracle123

alter session set container=ORCLPDB;

CREATE USER jw IDENTIFIED BY jw;
GRANT DBA TO jw;

-- Agora vamos nos conectar no user/schema jw com a senha jw e vamos criar uma tabela 
   dentro deste schema, buscando dados de uma 
-- tabela do schema scott

conn jw@ORCLPDB/jw
SHOW USER;

select * from scott.t2;

create table emp as select * from scott.t2;

select * from emp;

        ID NOME
---------- --------------------------------------------------
         1 Sandro
         4 Ana
         2 Maria
         3 Jo?o


- Ainda vamos aprender sobre indices em tabelas, que tem por objetivos ganhos de 
performance, mas para demonstrarmos este recurso
vamos criar um indice nesta tabela pelo campo NOME e uma primary ke(PK) pelo campo ID. 
Lembrando que a PK tem como objetivo
garantir que aquele dado será unico dentro de uma tabela. Uma PK pode ser formado 
por 1 coluna ou mais de 1 coluna.

create index idx_emp_nome on emp(NOME);

- Segue comando que traz todos os indices de uma tabela chamada EMP no atual schema

SELECT index_name, table_name FROM all_indexes WHERE table_name = 'EMP';

alter table emp add constraint pk_emp_id primary key (ID);

- Segue comando que traz a PK de uma tabela chamada EMP no atual schema

SELECT constraint_name, column_name
 FROM user_cons_columns
 WHERE table_name = 'EMP' AND 
 constraint_name IN (SELECT constraint_name FROM user_constraints 
 WHERE constraint_type = 'P');

- E vamos dar privilegio do user/schema scott ler esta tabela que criamos 
no user/schema jw

grant read on emp to scott;

- Para verificar privilegios em uma determinada tabela, quem deu e qual foi 
o privilegio.

SELECT GRANTOR, TABLE_SCHEMA, PRIVILEGE, GRANTEE, TABLE_NAME 
  FROM ALL_TAB_PRIVS WHERE TABLE_NAME = 'EMP';

- E para complicar mais um pouco vamos criar uma trigger na tabela EMP

create trigger trg_emp 
  after insert on EMP  
    BEGIN   
      NULL; 
    END;

- digite / para salvar 
/

- Para ver as trigger da tabela EMP

SELECT TRIGGER_NAME, TRIGGER_TYPE, TRIGGERING_EVENT, TABLE_NAME
  FROM ALL_TRIGGERS
  WHERE TABLE_NAME = 'EMP';

- Pode ainda rodar este select para verificar os objetos do seu schema atual, 
  ou se desejasse poderia ver isto tudo dentro do sql developer como itens dentro 
  do schema JW, ou seja, nome das tabelas, de dentro da tabela poderia ver a PK,
  os indices e as triggers.

select object_name, object_type from user_objects;

- AGORA, IMAGINA SE VC OU ALGUEM SEM QUERER DELETOU UMA TABELA COM TODOS OS DADOS 
  DE PRODUCAO E ESTA TABELA TINHA MILHOES DE LINHAS

drop table EMP;
select * from EMP;

- NAO ADIANTA TENTAR DAR ROLLBACK :) 
rollback;

select * from EMP;
select object_name, object_type from user_objects;

- E AGORA? RECOVERY A PARTIR DO ULTIMO BACKUP? E SE O NOSSO BACKUP FOSSE DE 1 DIA ATRÁS 
  E HOUVESSE MILHÕES DE ALTERACOES NESTA TABELAS, SOBRE VENDAS REALIZADAS?
- AQUI É A HORA QUE O SANGUE GELA E VOCE COMECÁ A ATUALIZAR O LINKEDIN.

- Vamos usar a flashback query que aprendemos

select * from EMP as of timestamp sysdate -1/1440;

ERROR at line 1:
ORA-00942: table or view does not exist

A TABELA INTEIRA DELETADA NAO FICA NO UNDO TABLESPACE.

- e AGORA?

- SE USOU DROP TABLE, TERÁ QUE USAR OUTRAS FUNCOES DA TECNOLOGIA FLASHBACK

SE RODAR UM COMANDO, VAI VERIFICAR O QUE EXISTE DENTRO DOS SEGMENTOS.

Em Oracle, um "segmento" refere-se a uma área específica de armazenamento do tablespace
que é alocada para armazenar dados de objetos. 
Um segmento pode ser associado a diferentes estruturas de armazenamento no Oracle, 
como tabelas, índices, clusters, entre outros.

:\Backups\videoscursoudemyBK\ORACLE\images\segmentos.png

Aqui estão alguns dos principais tipos de segmentos no Oracle:

Segmento de Dados da Tabela (TABLE DATA): Armazena os dados de uma tabela.

Segmento de Índice (INDEX): Armazena os dados de um índice associado a uma tabela.

Segmento de Rolback (ROLLBACK): Armazena informações necessárias para desfazer 
                                alterações em transações não confirmadas (rollback).

Segmento Temporário (TEMPORARY): Armazena dados temporários gerados por operações 
                                 como classificações e junções.

Os segmentos ainda sao dividendos em extends e estes em blocos de 8k onde os dados
ficam armazenados. Estes blocos no oracle podem ser alterados para 5k, 16k, 32k
mas o ideal é deixar o padrao para maioria dos sistemas oltp.

SELECT value FROM v$parameter WHERE name = 'db_block_size';

Para ambientes de dw, pode aumentar e fazer testes com 16 e 32kb.
*** futuramente nas aulas de performance, vou tentar demonstrar como altera, mas
esta é uma alteracao nao recomendada que geralmente o resultado traz perdas ao inves
de ganhos em ambientes oltp.

---

- MAS VAMOS AO COMANDO:

select segment_name, segment_type from user_segments;

VEJA O RESULTADO, que obtivemos ao rodar este comando dentro do schema JW:

BIN$ltblf+EtTBmDE4/jFGRlZw==$0
TABLE

BIN$SwTqeD5fSTaU0hPV1UTnrg==$0
INDEX

BIN$3VhAuEkqS3yoap5S4ENFpA==$0
INDEX

MAS, PORQUE AINDA EXISTE TABLE, JÁ QUE DELETAMOS A UNICA TABELA EXISTENTE 
DO SCHEMA JW? E O QUE SERIA ESTE CODIGO BIN$QgJtPkbUR3az2evX93xQ+g==$0  ???

- AGORA RODE ESTE COMANDO E VEJA O QUE ACONTECE:

select * from "BIN$ltblf+EtTBmDE4/jFGRlZw==$0";

        ID NOME
---------- --------------------------------------------------
         1 Sandro
         4 Ana
         2 Maria
         3 Joao

WOW
- NESTE MOMENTO NOSSO CORAÇÃO SE ENCHE DE ESPERANÇA :) 

- E AGORA, COMO PODEMOS EFETIVAMENTE RECUPERAR NOSSA TABELA?

Mas antes, vamos rodar este comando que vai mostrar mais detalhes sobre este objeto 
deletado, mas que ainda está em uma área de reciclagem do Oracle, tipo
sua lixeira do windows.

select * from user_recyclebin;

- e para recuperar...

flashback table emp to before drop;

- e se eu verificar se ainda existe algo para ser reciclado

select * from user_recyclebin;

- estará vazio agora a estrutura de reciclagem e agora, vamos ver nossa tabela 
recuperada.

select * from emp;

        ID NOME
---------- --------------------------------------------------
         1 Sandro
         4 Ana
         2 Maria
         3 Joao

- o parametro de reciclagem já vem ligado por default e para confirmarmos 
podemos usar o comando sho

sho parameter recyc

recyclebin                           string      on

*** se quisermos ver todos os parametros default do oracle ou que foram alterados: 
ainda iremos ter aula sobre isto.

sho parameter 


- Agora vamos rodar este comando novamente. Repare que o nome da tabela não tem mais 
o codigo para recuperar algo que foi deletado e já está com o nome correto, mas 
as triggers e os indices foram recuperados, mas ficaram com um nome errado e agora 
teriamos que alterar o nome dos indices e triggers para um nome mais padrão 
para indices
e triggers, para uma melhor documentacao.

select object_name, object_type from user_objects;

OBJECT_TYPE
-----------------------
EMP
TABLE

BIN$TQfLZr/TSFOwgn7iPPNpnQ==$0
TRIGGER

BIN$w6/yt2tJQe6sZlJ7r+GFRw==$0
INDEX

- vamos rodar este comando para vermos a constraint PK que foi deletada junto 
com a tabela emp. A PK foi recuperada junto com o a tabela, mas ficou com um nome 
extranho
e agora teriamos que alterar o nome da contraint para um nome mais claro 
do ojbetivo desta constraint, como fizemos anteriormente, quando criamos 
esta constraint para a PK.

select constraint_name from user_constraints;

CONSTRAINT_NAME
--------------------------------------------------------------------------------
BIN$hnkuNWklTnSVdrGuc0qLkQ==$0

- Vamos alterar o nome da trigger para o nome anterior correto, quando criamos, 
ou mesmo se desejasse poderia renomear para outro nome:

alter trigger "BIN$w7q7LjQFTuaLk/YlWmh/bA==$0" rename to trg_emp;

select object_name, object_type from user_objects;

OBS:  ESTAS ÁREA DE SEGMENTOS QUE GUARDAM OBJETOS DELETADOS, OCUPAM ÁREAS DO TABLESPACE 
E ESTÃO APENAS MARCADAS QUE PODEM SER USADAS
PELO TABLESPACE E ASSIM ESTAS INFORMACOES PODERÃO SER PERDIDAS EM DEFINITIVO SE NÃO 
HOUVER MAIS FORMAS DE AUMENTAR O TABLESPACE OU SE
O TABLESPACE NAO ESTIVER MARCADO PARA AUTOEXTEND, ENTÃO SE DELETOU ALGUM OBJETO 
OU DADOS, JÁ REVERTA DE FORMA IMEDIATA.

- Para alterar nome de indice. Se ficar confuso, porque uma tabela poderia ter varios 
indices. Renomei para um nome provisorio, veja quais
campos foram este indice, e o renomeie novamente.

alter index "BIN$SwTqeD5fSTaU0hPV1UTnrg==$0" rename to idx_name;

- Para renomear um nome de uma constraint, que pode ser por exemplo uma PK, 
ou uma FK.

ALTER TABLE EMP RENAME CONSTRAINT "BIN$Wc2f3kRfTiWTEGF36BuTPA==$0" TO pk_id;

select constraint_name from user_constraints;

conn sys as sysdba
Oracle123
SHOW USER;

----------------------------------------------------------------------------------------------------------------

LAB

Agora, vamos nos conectar pelo SQLPLUS

sqlplus sys as sysdba
pass: oracle123

alter session set container=ORCLPDB;

Execute:

select flashback_on from v$database;

- Defina ou altere a meta de retenção de flashback para um valor desejado (em minutos). 
O valor de exemplo a seguir é para um alvo de flashback de 24 horas 
(conforme recomendado anteriormente):
1440 É TEMPO EM MINUTOS

ALTER SYSTEM SET DB_FLASHBACK_RETENTION_TARGET=1440;

ERROR at line 1:
ORA-65040: operation not allowed from within a pluggable database

ERRO: COMO FALEI NAO PODE CONFIGURAR OU ALTERAR FLASHBACK DENTRO DO PDB
VAMOS VOLTAR PARA CDB

CONNECT sys as sysdba
Oracle123

ALTER SYSTEM SET DB_FLASHBACK_RETENTION_TARGET=1440;

- Defina uma retenção de UNDO associada, necessária para determinados recursos de 
flashback, como vimos para as query flashback.
Aqui, definimos uma retenção de desfazer de 24 horas (em segundos), equivalente 
a metade do DB_FLASHBACK_RETENTION_TARGET, como na Etapa anterior:

ALTER SYSTEM SET UNDO_RETENTION=86400;

- PODEMOS AINDA ALTERAR O TAMANHO QUE QUEREMOS ALOCAR EM UM DISCO:

ALTER SYSTEM SET DB_RECOVERY_FILE_DEST_SIZE = 300M;

Aumente o tamanho conforme necessário. Certifique-se de ter espaço 
suficiente disponível no disco.


---

LAB

AGORA VAMOS FAZER OUTRO LAB AINDA DENTRO DA TECNOLOGIA FLASHBACK DATABASE

- IMAGINA QUE POR ENGANO TENHA DELETADO UM USER, MAS DELETOU O USER ERRADO, E NA
- VERDADE ELE JÁ ERA UM SCHEMA COM TABELAS, VIEWS, PACOTES, ETC ETC ETC.

Precisamos saber em qual momento ocorreu uma operacao que precisamos desfazer, 
ou ao menos, no momento anterior ao atual e para isto, ai entra o SCN.

O CURRENT_SCN (System Change Number) no Oracle é um número que representa o ponto 
mais recente no tempo em que ocorreu uma alteração no banco de dados. 
Assim ele é usado internamente pelo Oracle para controlar e registrar alterações.

sqlplus sys as sysdba
pass:oracle123

Para obter o CURRENT_SCN, você pode usar a seguinte consulta SQL:

SELECT CURRENT_SCN FROM V$DATABASE;

CURRENT_SCN
-----------
????????

- Vamos confirmar qual user estamos

sho user;

USER is "SYS"

- Imagine que voce com um privilegio de SYS, deletou um user por engano, 
e na verdade era todo um SCHEMA com objetos e tudo mais

Vamos então criar este novo LAB

alter session set container=ORCLPDB;

CREATE USER NOVO_USUARIO IDENTIFIED BY sua_senha;

-- Atribuir alguns privilégios ao novo usuário
GRANT CONNECT, RESOURCE TO novo_usuario;

-- Conceder ao novo usuário privilégios no tablespace USERS, para que tenha espaco no 
tablespace user para criar objetos e inserir dados.
ALTER USER novo_usuario QUOTA UNLIMITED ON USERS;

-- Tabela 1
CREATE TABLE novo_usuario.tabela1 (
    id NUMBER PRIMARY KEY,
    nome VARCHAR2(50)
);

-- Tabela 2
CREATE TABLE novo_usuario.tabela2 (
    id NUMBER PRIMARY KEY,
    descricao VARCHAR2(100)
);

-- Inserir dados na tabela1
INSERT INTO novo_usuario.tabela1 VALUES (1, 'Registro 1');
INSERT INTO novo_usuario.tabela1 VALUES (2, 'Registro 2');
commit;

SELECT * FROM novo_usuario.tabela1;

-- Inserir dados na tabela2
INSERT INTO novo_usuario.tabela2 VALUES (3, 'Descricao 1');
INSERT INTO novo_usuario.tabela2 VALUES (4, 'Descricao 2');
commit;

SELECT * FROM novo_usuario.tabela2;

--- AGORA VAMOS DELETAR ESTE USER/SCHEMA EM CASCATA, OU SEJA, VAI DELETAR TUDO QUE 
EXISTIR DENTRO DESTE SCHEMA

-- MAS ATENCAO, ANTES DE EXECUTAR COMANDOS DE FORMA MANUAL NO BANCO DE DADOS, QUE PODEM 
  IMPACTAR TODO UM BANCO DE DADOS, COMO DELECAO DE USER, TABELAS, DELECAO DE UMA GRANDE
   QUANTIDADE DE DADOS, UPDATES GRANDES, IMPORTACAO DE TABELAS, ETC, GUARDE O NUMERO DO 
  SCN ANTES DE EXECUTAR ESTES COMANDOS.
   ESTE SCN SERÁ FUNDAMETAL, PARA VOLTARMOS O BANCO IMEDIATAMENTE ANTES DO COMANDO QUE 
  FEZ DE FORMA MANUAL.

---- VAMOS VER O SCN ATUAL

SELECT CURRENT_SCN FROM V$DATABASE;

CURRENT_SCN
20093501

obs: GUARDE o seu SCN

No caso, de comandos que alteram dados como inserts, deletes e updates, ainda teria 
a opcao de, antes de dar um commit, 
checar a tabela com select, para executar rollback se fosse necessario.

Mas no caso de delecao de objetos, como o que vamos fazer abaixo, nao consegue voltar 
com rollback, mas sim apenas com processos de restore a
partir de backups realizados e isto pode 
ser um processo longo e poderá bloquear todo um banco de dados enquanto o restore 
estiver sendo executado, então guarde o SCN ATUAL ANTES
DE EXECUTAR COMANDOS COMO OS ABAIXO.

- VAMOS RODAR:

drop user novo_usuario cascade;

User dropped.

SELECT * FROM novo_usuario.tabela1;
SELECT * FROM novo_usuario.tabela2;

TODOS OS OBJETOS, COMO TABELAS, PERMISSOES DE ACESSO, DADOS, VIEWS, STORAGE PROCEDURES, 
FUNCTIONS, PACOTES, ETC, QUE ESTAVAM SOBRE
O USER/SCHEMA novo_usuario foram deletados. Em outros sistemas gerenciadores de banco de 
dados, teria que voltar o backup, mas 
no Oracle temos como recuperar de uma forma muito mais rápida e simples.

---- AGORA SISTEMAS, SITES ESTAO FORA DO AR E PARA RETORNAR BACKUP SAO 8 HORAS FORA 
DO AR E AGORA???

-- PARA O ORACLE DATABASE
conne sys as sysdba
Oracle

Verifique que agora está no CDB.

SELECT NAME, CDB FROM V$DATABASE;

shu IMMEDIATE;

-- Depois de parado o ORACLE, vamos montar, para apenas sys ou dba ter acesso 
para recuperar o que foi perdido e nao deixar mais ninguem logar no Oracle

startup mount

-- e agora vamos voltar para SCN GUARDADO ANTES DO COMANDO DADO QUE DELETOU O SCHEMA. 
ESTE FOI O SCN QUE CAPTURAMOS.
-- vamos rodar agora para tentar recuperar o user/schema.

OBS: COLOQUE NO SCN ABAIXO O SEU, QUE GUARDOU.

flashback database to scn 20093501;

Flashback complete.

-- E VAMOS LIBERAR PARA USO PARA TODOS

****************************** PODE PULAR ESTA PARTE
*** ERRATA. NA AULA EU PAREI O ORACLE NOVAMENTE E DEI MOUNT MAS NAO ERA NECESSARIO
*** PORQUE O ORACLE JA ESTAVA PARADO E NO MODO MOUNT
SHUTDOWN IMMEDIATE;
STARTUP MOUNT;
****************************** ATE AQUI

****************************** CONTINUAR A EXECUCAO DAQUI
ALTER DATABASE OPEN RESETLOGS;

-- Isso indica que você está iniciando o Oracle com um novo file de 
logs de redo no disco, e os anteriores ficarão no disco para futuro uso, por exemplo
recovery point in time. 

Esta option é obrigatoria apos um database flashback.

ATENCAO: SE POR ALGUM MOTIVO, TIVER UM ERROR E NAO CONSEGUIR ABRIR O TABLESPACE SYSTEM, 
COMO EU JA TIVE:
************************* SE HOUVE ERRO QUANDO TENTOU ABRIR ORACLE COM RESETLOGS
ERROR at line 1:
ORA-01194: file 1 needs more recovery to be consistent
ORA-01110: data file 1: 'C:\APP\ADMINISTRATOR\ORADATA\ORCL\SYSTEM01.DBF'

Isso significa que o Oracle identificou que o arquivo SYSTEMM01.DBF ainda não está em 
um estado apropriado para ser aberto com RESETLOGS.
Para resolver isso, você pode tentar realizar uma recuperação adicional para o arquivo 
de dados específico antes de tentar abrir o banco de dados com RESETLOGS. 
Siga estas etapas:

RECOVER DATAFILE 'C:\APP\ADMINISTRATOR\ORADATA\ORCL\SYSTEM01.DBF';
Media recovery complete.

- Agora tente novamente mas sem o resetlogs:

ALTER DATABASE OPEN;

Database altered
*********************** ATE AQUI, SE HOUVE ERRO NA ABERTURA DO ORACLE COM RESETLOG

AGORA, SEU BANCO ESTÁ LIBERADO PARA LEITURAS E GRAVACOES.

VAMOS VERIFICAR SE A INSTANCIA ORACLE ESTA ABERTO PARA USO

SELECT STATUS FROM V$INSTANCE;

VAMOS AO PDB

alter session set container=ORCLPDB;

SELECT * FROM novo_usuario.tabela2;
SELECT * FROM novo_usuario.tabela1;

-----------------------------------------------------------------------------------------------------------------------------------

LAB

RESTORE POINTS AND FLASHBACK DATABASE

Muitas vezes, durante a realização de testes de benchmarking, é necessário carregar 
um banco de dados limpo antes do início de uma nova execução. 
Uma maneira de garantir um banco de dados limpo é recriar o banco de dados inteiro 
antes de cada execução de teste, 
mas dependendo do tamanho dele, essa abordagem pode consumir muito tempo ou ser 
ineficiente.

Ou ainda, poderá realizar muitas alteracoes em ambientes de homolagacao/dev/qa e 
gostaria de voltar o banco de dados a um ponto exatamente anterior
a estas alteracoes, sem ter que precisar fazer backup completo antes e depois de 
alteracoes ainda teria que fazer todo um restore, que poderia 
depender do tamanho da base de dados levar dias, o que poderia atrapalhar 
a produtividade da equipe de desenvolvimento.

Este lab descreve como usar o recurso de flashback da Oracle para restaurar rapidamente 
um banco de dados para um estado que existia 
antes da execução da carga de trabalho. Mais especificamente, este lab descreve etapas 
sobre como usar os ‘guaranteed restore points - pontos de restauração garantidos’.

Ponto de restauração: 
O ponto de restauração nada mais é do que um nome associado a um carimbo de data/hora 
ou SCN do banco de dados. 
Pode-se criar um ponto de restauração normal ou um ponto de restauração garantido. 

ATENCAO: 
A diferença entre os dois é que o ponto de restauração garantido permite que você faça 
flashback para o ponto de restauração, 
independentemente do parâmetro de inicialização DB_FLASHBACK_RETENTION_TARGET, 
ou seja, ele está sempre disponível 
(assumindo que você tenha espaço suficiente na área de recuperação flash).

Ponto de restauração garantido:

Pré-requisitos: A criação de um ponto de restauração garantido requer os seguintes 
pré-requisitos:
. O usuário deve ter privilégios de sistema SYSDBA
. Deve ter criado uma área de recuperação flashback
. O banco de dados deve estar no modo ARCHIVELOG

Crie um ponto de restauração garantido:
A primeira coisa a fazer é criar um ponto de restauração garantido para que você possa 
fazer flashback dele sempre antes 
de iniciar uma nova carga de trabalho ou alteracao que considere critica e que talvez 
precise retornar posicao anterior do banco, sem 
o uso de um backup/restore que é um processo bem mais demorado, mas que sempre é 
interessante que o faça tambem, porque no final
é o seu emprego.

As etapas são as seguintes:

sqlplus sys as sysdba;

- Verifique se o ARCHIVELOG está ativo. Se não estiver ativo, deve ativar 
(volte laboratórios passados onde ativamos)

select log_mode from v$database;

LOG_MODE
------------
ARCHIVELOG

- VAMOS ALTERAR O tamanho PARA 400M para a área de recuperação, por exemplo:

ALTER SYSTEM SET db_recovery_file_dest_size = 400M SCOPE=BOTH;

- Em seguida, ALTERE o diretório de recuperação. Certifique-se de que o caminho 
especificado exista no sistema de arquivos:
* crie diretorio antes na sua vm c:\oracleflashbackdatabase

ALTER SYSTEM SET db_recovery_file_dest = 'c:\oracleflashbackdatabase' SCOPE=BOTH;

obs: SCOPE=BOTH: Isso aplicaria as configurações tanto no SPFILE quanto na memória para 
a sessão atual. 
Isso significa que as configurações seriam efetivas imediatamente para a sessão atual 
e também seriam persistidas no SPFILE, 
tornando-as efetivas após a próxima reinicialização do banco de dados.

- Rode:

 SELECT name, value FROM v$parameter WHERE name = 'db_recovery_file_dest';

NAME                    VALUE
 ------------------------
db_recovery_file_dest   c:\oracleflashbackdatabase

- Vamos criar um ponto de restauracao garantida chamada CLEAN_DB2, mas poderia ser 
outro nome, inclusive com uma data junto ao nome, o que é interessante.

create restore point CLEAN_DB2 guarantee flashback database;

******** SE APARECER O ERRO ABAIXO
ERRO:
ERROR at line 1:
ORA-38784: Cannot create restore point 'CLEAN_DB2'.
ORA-38786: Recovery area is not enabled.

SE RECEBEU O ERRO ACIMA, verifique se a área de recuperação está configurada 
e habilitada, CONFORME FIZEMOS EM AULAS PASSADAS.
Você pode verificar a configuração atual executando o seguinte comando SQL:

 SELECT name, value FROM v$parameter WHERE name = 'db_recovery_file_dest';

NAME                    VALUE
 ------------------------
db_recovery_file_dest

DICA: CASO TENHA O VALUE VAZIO É PORQUE NAO TEM AINDA CONFIGURADO UM LOCAL PARA GUARDAR 
OS FILES DE RECUPERACAO E NEM O TAMANHO DESTA AREA, MAS JA CONFIGURAMOS EM AULAS 
PASSADAS.

******** ATE AQUI SE APARECEU O ERRO QUANDO TENTOU CRIAR AREA DE RECUPERACAO

SE A AREA DE RECUPERACAO FOI CRIADA COM SUCESSO VAI APARECER:

Restore point created.
  
- Verifique o nome CLEAN_DB2 que foi criado e guarde ESTE NOME e veja o SCN referente 
ao ponto atual do banco de dados.

SELECT SCN,NAME FROM v$restore_point;

GUARDE O NOME DESTE PONTO DE RESTAURACAO, PORQUE PODERIA CRIAR VARIOS

20104366
CLEAN_DB2

SCN, ou "System Change Number".  um conceito usado em sistemas de gerenciamento de 
banco de dados, especialmente no 
contexto de bancos de dados Oracle. Ele representa um número sequencial que identifica 
um ponto específico no tempo em que uma alteração foi feita no banco de dados.

- agora vamos criar um usuario novo para o nosso teste.

alter session set container=ORCLPDB;

CREATE USER meu_esquema99 IDENTIFIED BY minha_senha;
GRANT UNLIMITED TABLESPACE TO meu_esquema99;

CREATE TABLE meu_esquema99.usuarios (
    id NUMBER GENERATED BY DEFAULT ON NULL AS IDENTITY,
    nome VARCHAR2(50),
    email VARCHAR2(100)
);

INSERT INTO meu_esquema99.usuarios (nome, email) VALUES ('João', 'joao@example.com');

commit;

select * from  meu_esquema99.usuarios;

        ID NOME
---------- --------------------------------------------------
EMAIL
--------------------------------------------------------------------------------
         1 Joao
joao@example.com


-- RESTAURANDO...

-- AGORA VAMOS VOLTAR O BANCO DE DADOS PARA O MOMENTO ANTERIOR A CRIACAO DO USUARIO  
  OU SE FOSSE EM UM AMBIENTE DE REAL, PARA UM PONTO
   ANTERIOR AS VARIAS MUDANÇAS NO BANCO DE DADOS. LEMBRE-SE QUE MARCARMOS O PONTO DE 
  RECUPERACAO, ANTES DA CRIACAO DESTE NOVO SCHEMA
   E POR CONSEQUENCIA DA CRIACAO DA TABELA meu_esquema99.usuarios.
   ENTAO, QUANDO RETORNARMOS O BANCO DE DADOS PARA O POINT MARCADO, QUE DEMOS O NOME 
  DE CLEAN_DB2, ESTE SCHEMA E A TABELA NAO DEVERIA EXISTIR MAIS.

CONNE SYS AS SYSDBA
Oracle123

shutdown immediate;
startup mount;

flashback database to restore point CLEAN_DB2;
Flashback complete.

alter database open resetlogs;

- E FINALMENTE RODE O COMANDO E VEJA QUE O BANCO RETORNOU PARA O PONTO ANTES 
DA CRIACAO DO SCHEMA MEU_ESQUEMA99 E DA TABELA USUARIOS:

alter session set container=ORCLPDB;

select * from  meu_esquema99.usuarios;                             *

ERROR at line 1:
ORA-00942: table or view does not exist

MAS OS OUROS OBJETOS QUE FORAM CRIADOS ANTES DO PONTO DE RECUPERACAO CONTINUAM
EXISTINDO

SELECT * FROM novo_usuario.tabela1;

-- E PARA DELETAR UM PONTO DE RESTAURACAO CRIADO

conn sys as sysdba
oRACLE123

DROP restore point CLEAN_DB2;

-----------------------------------------------------------------------------------------------------------------------------------

COMECA AQUI
()()()()

VAMOS AGORA COMEÇAR UM NOVO ASSUNTO:

