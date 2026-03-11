Curso Oracle Completo
Instrutor: Sandro Servino
https://www.linkedin.com/in/sandroservino/?originalSubdomain=pt
https://www.udemy.com/user/sandro-servino-3/

MULTITENANT (multilocatário) - CBD E PDBS

vAMOS PARA ALGUNS CONCEITOS MAIS DETALHADOS:

Arquitetura Multitenant no Oracle:
A arquitetura multitenant no Oracle refere-se a um modelo que permite que um único banco de dados (Container Database ou CDB) 
possa suportar vários bancos de dados lógicos (Pluggable Databases ou PDBs). Isso significa que você pode ter vários bancos de dados isolados 
compartilhando os mesmos recursos físicos (servidor, disco, cpu e memoria).

CDB (Container Database):
É o banco de dados principal na arquitetura multitenant. Ele contém as estruturas de dados e metadados compartilhados, 
além de fornecer recursos de sistema. Em termos simples, o CDB é como o "contêiner" que abriga todos os bancos de dados lógicos (PDBs) associados a ele.

CADA CDB TEM 1 INSTANCIA ORACLE E FICA CARREGADA NA MEMORIA FISICA DO SERVER, APOS STARTUP E A INSTANCIA ORACLE DE UMA FORMA GERAL 
ALOCA MEMORIA FISICA PARA O SGA E PGA E TAMBEM PARA OS PDBS

PDB (Pluggable Database):
São os bancos de dados plugaveis que residem logicamente dentro do CDB. Cada PDB é como um banco de dados independente com suas próprias tabelas, 
esquemas, usuarios e objetos. 
OS PDBS FICAM FISICAMENTE DENTRO DOS FILES DO BANCO DE DADOS ORACLE, NO DISCO, E QUANDO O STARTUP DO ORACLE OCORRE, ESTAS ESTRUTURAS LOGICAS VEM PARA A INSTANCIA DO ORACLE
QUE ESTA NA MEMORIA FISICA DO SERVIDOR.

O benefício principal é que os PDBs compartilham os recursos do CDB, permitindo uma utilização mais eficiente dos recursos fisicos do servidor e do Oracle que
foram instanciados na memoria do servidor (SGA, PGA, PROCESSOS BACKGROUND)

A partir do Oracle Database 20C, um banco de dados contêiner multilocatário (MULTITENANT) é a única arquitetura suportada. 
Nas versões anteriores, a Oracle oferecia suporte a bancos de dados não contêineres (não CDBs), o que em termos de compartilhamento de recursos e gestao era muito ruim
e causada disperdicio de recursos e gastos financeiros em termos de licencas Oracle.

*** Vamos ver esta imagem mais simples: C:\Backups\videoscursoudemyBK\ORACLE\images\MULTITENANT

Em resumo, a arquitetura multitenant permite a consolidação de vários bancos de dados em um único servidor, 
proporcionando maior eficiência e otimização de recursos, enquanto os PDBs mantêm a aparência de bancos de dados separados para as aplicações e usuários.

OBS: Quando é falado PDB, não pense como banco de dados logico que ocorre no SQL SERVER, MYSQL E POSTGRESQL que voce cria atraves do comando CREATE DATABASE NOMOBANCO.
No contexto do BANCO DE DADOS ORACLE, pense no PDB como um container logico onde voce podera ter schemas, tabelas, usuarios, de diferentes aplicacoes, e este container logico
esta dentro de uma estrutura fisica chamada DATABASE que inclusive pode ter milhares de outros containers. 

Reforcando o entendimento sobre PDB, para quem trabalha com SQL SERVER, PODERIA FAZER UMA ANALOGIA
COM UMA INSTANCIA COMPLETA DE UMA INSTANCIA SQL SERVER isolados de outra instancia SQL SERVER, mas ao mesmo tempo sob a gestao de algo maior que seria o CDB, 
e que no Oracle cada PDB pode ter dentro milhares de databases se fosse no sql server, so que para o ORACLE databases conhecemos como USER/SCHEMA.

Confuso? vai melhorar. LEMBRE-SE QUE O ORACLE É O MAIS ANTIGO COMPARADO COM OS OUTROS SGDB E CONCEITOS DO ORACLE SÃO UM POUCO DIFERENTE.

Uma base de dados do tipo “CDB” pode conter de zero á CENTENAS OU MILHARES DE “Pluggable Databases” incluindo as “SEED”, que é a base de dados espelho, 
que será usado como referencia, quando
criamos um novo PDB. Pense como ao MODEL do SQL SERVER.

Com essa arquitetura surgem as dúvidas de cómo serão administrados 
os usuários e respectivos privilégios. 
Existem duas grandes categorías de users e roles:

LOCAL vinculados aos PDBS
COMMON vinculados ao CDB

Características:

- Os usuários podem ser local ou Common (usuarios comuns).
- Cada PDB contém seu próprio dicionário de dados.
- Os usuários COMMON (comuns) se registram no dicionário do "CDB$ROOT". 
  Crie usuário comum caso deseje que este usuario tenha capacidade 
  de administrar o proprio cdb e os pdbs.
- Os usuários locais se registram no dicionário de PDB.
- O Oracle controla o prefixo dos usuários comuns que estao no CDB. 
  Não se deve alterar este parâmetro sem o suporte da Oracle 
  que por padrão todo usuario comum que é criado no CDB, 
  e a Oracle exige um c## na frente do nome e esperasse que usuarios 
  criados em nivel de CDB receba privilegio para monitorar e gerenciar PDBs. 

Tudo que devemos saber sobre usuarios do tipo “LOCAL”:
- Os usuarios locais podem realizar tarefas somente dentro da PDB 
  onde foram criados. 
- Não podem conectar-se a nenhuma outra PDB a nao ser que seja tambem 
  criado em outro pdb com os devidos privilegios, inclusive podendo ser 
  criado com o mesmo nome e senha.
- Um usuário local, se receber este privilegio, pode criar usuários locais, 
  mas não usuários comuns. Os usuários locais só podem ter privilégios 
  concedidos localmente.

LAB 1: 

VAMOS NOS CONECTAR COMO SUPER USUÁRIO SYS, criado na instalacao do Oracle.

sqlplus / as sysdba

-- Vamos ver onde o SYS está conectado e vamos verificar o nome padrao 
   do CDB CRIADO:

SELECT con_id, dbid, name FROM v$containers WHERE con_id = 1;

-- Quando você executa o proximo comando, Oracle retorna o nome do container 
  atual, que pode ser um PDB específico se você estiver conectado a um, 
  ou o próprio CDB se estiver conectado, que será o caso. 
  Isso é útil para verificar a qual parte da arquitetura multitenant 
  sua sessão está atualmente vinculada.

 show con_name;

CON_NAME
------------------------------
CDB$ROOT

-- Para verificar os PDBS existentes:

SELECT name FROM v$pdbs;

NAME
--------------------------------------------------------------------------------
PDB$SEED
ORCLPDB

obs: PDB$SEED é um PDB modelo que é usado com um espelho, para quando criarmos
um novo PDB.
o ORCLPDB é o nosso PDB default unico, vinculado ao CDB CDB$ROOT, que foi 
criado com este nome a partir da instalacao que fizemos.
DENTRO DESTE PDB todos os nossos objetos e dados serão criados e gerenciados 
pelo Oracle e os sistemas dos clientes apontarao para este PDB.


-----------------------

LAB 2:

Os usuários COMMON podem exercer funções sobre o CDB “CDB$ROOT” e sobre 
qualquer PDB de acordo com os privilégios que são atribuidos em cada container. 
Relembrando, oS usuarios COMMOM devem ser criados com prefixos c## o C##

create user C##COMMONUSER identified by "commonuser" container=all;
grant connect to C##COMMONUSER container=all;
grant create table  to C##COMMONUSER container=current;
create table t1(a number ); 
-- EU ESTOU CRIANDO TABELA NO CONTEXTO DO SUPER USER SYS

- Vamos nos conectar agora no CDB com o user C##COMMONUSER
conn  C##COMMONUSER/commonuser;

SHOW USER;
show con_name;

CON_NAME
------------------------------
CDB$ROOT

-- E AGORA ESTE USER PODE CRIAR UMA TABELA NO CDB, MAS APENAS COMO EXERCICIO, 
   PORQUE OBJETOS SÃO NORMALMENTE CRIADOS NOS PDBS.

create table t1(a number ); 
drop table t1;

-- VAMOS NOS CONECTAR COMO SYS E REVOGAR A PERMISSAO DO USER C##COMMONUSER 
   criar tabelas no CDB

conn  sys as sysdba;
revoke create table  from C##COMMONUSER container=current;

-- VAMOS TESTAR E VERIFICAR SE O USER C##COMMONUSER PODE CRIAR TABELAS.

conn  C##COMMONUSER/commonuser;
SHOW USER;
create table t1(a number );

ERROR at line 1:
ORA-01031: insufficient privileges

-- E COMO EU CRIO USERS LOCAL PARA UM PDB ESPECIFICO?

conn  sys as sysdba;

show con_name;

-- VAMOS MUDAR A SESSAO AGORA PARA O PDB UNICO CRIADO NA INSTALACAO ORCLPDB

alter session set container=ORCLPDB;

show con_name;

CON_NAME
------------------------------
ORCLPDB

-- VAMOS CRIAR AGORA UM USER LOCAL DENTRO DO PDB ATUAL (CURRENT) 
   QUE ESTÁ CONECTADO QUE É O ORCLPDB

create user sandrosilva identified by "silva123" container=current;
User created.

-- SE AO INVES DE APARECER USER CREATED APARECER O ERRO ABAIXO:
ERROR: Database not open

Se aparecer este mensagem é porque seu PDB nao deve estar aberto
para conexoes. Neste caso, rode estes comandos:

SELECT OPEN_MODE FROM V$DATABASE;
dica: O resultado desta consulta mostrará se o CDB está aberto em modo 
"READ WRITE" ou "READ ONLY". 
Se estiver "MOUNTED", isso significa que o banco de dados não está aberto.

Alternativamente, você pode usar o seguinte comando SQL*Plus específico para 
verificar se o banco de dados está aberto:

SELECT STATUS FROM V$INSTANCE;
Se o banco de dados estiver aberto, o resultado será "OPEN". 
Se estiver fechado, o resultado será "MOUNTED".

alter pluggable database ORCLPDB open;

-- ERRO ATE AQUI SE O PDB NAO ESTAVA ABERTO.

grant connect to sandrosilva container=current;

-- SE TENTAR CRIAR UM COMMON USER COM PREFIXO c## no PDB nao vai conseguir, 
   porque consegue criar commom user apenas no CDB.
create user c##sandrosilva identified by "silva123" container=current;
create user c##sandrosilva identified by "silva123" container=ORCLPDB;

ERROR at line 1:
ORA-65094: invalid local user or role name

-- AGORA PODE CRIAR USER NO PDB, MAS SEM USAR O PREFIXO

create user sandrosilva2 identified by "silva123" container=current;
grant connect to sandrosilva2 container=current;

-- VAMOS RETORNAR PARA O CONTAINER CDB

alter session set container=CDB$ROOT;

show con_name;

CON_NAME
------------------------------
CDB$ROOT


-----------------------------

LAB 3

VAMOS FAZER ALGUNS EXERCICIOS A MAIS COM CDB E PDBS

- vamos ver novamente os PDBs EXISTENTES DENTRO DO CDB:

SELECT name FROM v$pdbs;

NAME
--------------------------------------------------------------------------------
PDB$SEED
ORCLPDB

- Vamos agora criar um novo PDB dentro do CDB:
https://docs.oracle.com/en/database/oracle/oracle-database/21/sqlrf/CREATE-PLUGGABLE-DATABASE.html#GUID-F2DBA8DD-EEA8-4BB7-A07F-78DC04DB1FFC

Vamos verificar qual CDB que está corrente e se está aberto:

show con_name;

SELECT OPEN_MODE FROM V$DATABASE;
dica: O resultado desta consulta mostrará se o CDB está aberto em modo 
"READ WRITE" ou "READ ONLY". 
Se estiver "MOUNTED", isso significa que o banco de dados não está aberto.

Alternativamente, você pode usar o seguinte comando SQL*Plus específico para 
verificar se o banco de dados está aberto:

SELECT STATUS FROM V$INSTANCE;
Se o banco de dados estiver aberto, o resultado será "OPEN". 
Se estiver fechado, o resultado será "MOUNTED".

-- Estando conectados no CDB que queremos criar um novo PDB e tendo
   verificado que o Banco de dados está aberto, vamos criar o nosso PDB:

CREATE PLUGGABLE DATABASE pdb1 ADMIN USER admin IDENTIFIED BY benvindo1 
STORAGE (MAXSIZE 2G);

ERROR at line 1:
ORA-65016: FILE_NAME_CONVERT must be specified

-- PRECISAMOS INFORMAR PARA O ORACLE, ONDE POR PADRAO QUEREMOS CRIAR NOSSOS 
   PDBS, OU TERIAMOS QUE A CADA PDB INFORMAR ONDE 
   IREMOS CRIAR, ENTAO RODE:

Vamos criar um novo diretorio antes: C:\app\newpdbs

Agora vamos falar para o Oracle que poderemos criar PDBs neste diretorio 
e iremos no scope deixar
registrado em memoria fisica e no arquivos de parametros chamado spfile 
para quando houver um boot do ORACLE esta 
configuracao nao ser perdida.

ALTER SYSTEM SET db_create_file_dest='C:\app\newpdbs' SCOPE=both;

e para verificarmos se está configurado:

SQL> show parameter create

NAME                                 TYPE        VALUE
------------------------------------ ----------- ------------------------------
create_bitmap_area_size              integer     8388608
create_stored_outlines               string
db_create_file_dest                  string      C:\app\newpdbs   
db_create_online_log_dest_1          string
db_create_online_log_dest_2          string
db_create_online_log_dest_3          string
db_create_online_log_dest_4          string
db_create_online_log_dest_5          string

-- Agora vamos tentar novamente criar um PDB neste diretorio:

CREATE PLUGGABLE DATABASE pdb1 ADMIN USER admin IDENTIFIED BY benvindo1 
STORAGE (MAXSIZE 2G);

-- Vamos rodar o comando para vermos os PDBS existentes:

SELECT name FROM v$pdbs;

NAME
--------------------------------------------------------------------------------
PDB$SEED
ORCLPDB
PDB1

-- Vamos no windows e vamos ver o conteudo do diretorio: C:\app\newpdbs 

dica: Com multitenant agora é muito simples criar banco de dados novos. 

-- e se quisermos criar um novo PDB?
CREATE PLUGGABLE DATABASE pdb2 ADMIN USER admin IDENTIFIED BY benvindo1 
STORAGE (MAXSIZE 1G);

SELECT name FROM v$pdbs;

NAME
--------------------------------------------------------------------------------
PDB$SEED
ORCLPDB
PDB1
PDB2

-- Vamos no windows e vamos ver o conteudo do diretorio: C:\app\newpdbs 
Vai verificar que teremos diretorios referentes a 2 PDBS independentes, 
mas que estao compartilhando recursos do mesmo CDB.

DICA: AGORA IMAGINE QUE VOCE JA TENHA UM PDB TOTALMENTE POVOADO EM PRODUCAO, 
COM USERS, TABELAS, ETC E DESEJA
CRIAR UM NOVO PDB PARA EQUIPE DE DESENVOLVIMENTO COMO UM CLONE DE UM PDB 
EXISTENTE?

CREATE PLUGGABLE DATABASE pdb3 FROM pdb2;

SELECT name FROM v$pdbs;

NAME
--------------------------------------------------------------------------------
PDB$SEED
ORCLPDB
PDB1
PDB2
PDB3

-- Vamos no windows e vamos ver o conteudo do diretorio: C:\app\newpdbs 
Vai verificar que teremos diretorios referentes a 3 PDBS independentes 
mas que estao compartilhando recursos do mesmo CDB.


-----------------------------

LAB 4

Se você quiser deletar o PDB2 do seu banco de dados Oracle, você pode fazer 
isso usando o comando DROP PLUGGABLE DATABASE. 
No entanto, antes de excluir um PDB, verifique se não há dados importantes 
nele e se você tem um backup recente, caso precise recuperar os dados 
posteriormente.

Aqui está o comando para excluir o PDB2:

DROP PLUGGABLE DATABASE pdb2 INCLUDING DATAFILES;

Este comando excluirá o PDB2, incluindo todos os seus datafiles, que ainda 
iremos conversar sobre datafiles e tablespaces.
A opção INCLUDING DATAFILES garante que os datafiles associados ao PDB2 
também sejam excluídos do sistema de arquivos.

Depois de executar este comando, o PDB2 e todos os seus objetos associados 
serão removidos permanentemente do banco de dados Oracle. 

SELECT name FROM v$pdbs;

NAME
--------------------------------------------------------------------------------
PDB$SEED
ORCLPDB
PDB1
PDB3

obs: Repare que mesmo o PDB3 sendo clone do PBD2, ele continua 
independentemente da exclusao do PDB2.

-- Vamos no windows e vamos ver o conteudo do diretorio: C:\app\newpdbs 
Vai verificar que teremos diretorios referentes a 3 PDBS independentes ainda, 
mas se entrar dentro do subdiretorio DATAFILES, 
todos os files foram deletados. Podera deletar o diretorio se quiser, 
mas cuidado para nao deletar o diretorio errado.


--------------------

LAB 5

- Agora vamos abrir o PDB1 e vamos criar um usuario e uma tabela.

show pdbs;

alter pluggable database pdb1 open;

show pdbs;

    CON_ID CON_NAME                       OPEN MODE  RESTRICTED
---------- ------------------------------ ---------- ----------
         2 PDB$SEED                       READ ONLY  NO
         3 ORCLPDB                        MOUNTED
         4 PDB1                           READ WRITE NO
         6 PDB3                           MOUNTED

-- Vamos abrir o PDB default ORCLPDB da instalacao do Oracle

alter pluggable database ORCLPDB open;

show pdbs;

    CON_ID CON_NAME                       OPEN MODE  RESTRICTED
---------- ------------------------------ ---------- ----------
         2 PDB$SEED                       READ ONLY  NO
         3 ORCLPDB                        READ WRITE NO
         4 PDB1                           READ WRITE NO
         6 PDB3                           MOUNTED

-- Agora estes 2 PDBs estão prontos para serem conectados e podemos criar 
   users, schemas, tabelas, dados, etc

-- Vamos nos conectar agora no PDB1:

ALTER SESSION SET CONTAINER=pdb1;

SHOW CON_NAME;

CON_NAME
------------------------------
PDB1

-- COMO AGORA EU POSSO CRIAR UM USER DENTRO DESTE PDB1?

CREATE USER novo_usuario IDENTIFIED BY senha;

Lembre-se que eu estou com o super usuario SYS. 

Você provavelmente desejará conceder privilégios ao novo_usuario, 
com o privilégio CONNECT para ele se conectar no banco de dados PDB1.

Aqui está um exemplo:

GRANT CONNECT, RESOURCE TO novo_usuario;

E se eu quiser criar uma tabela nova dentro do PDB1?

CREATE TABLE minha_tabela (
    coluna1 VARCHAR2(50),
    coluna2 NUMBER
);


-- Agora vamos:

Inserir dados na tabela:
INSERT INTO minha_tabela  (coluna1, coluna2) VALUES ('valor1', 123);
INSERT INTO minha_tabela  (coluna1, coluna2) VALUES ('valor2', 123);

Selecionar dados da tabela:
SELECT * FROM minha_tabela;

Excluir dados da tabela:
DELETE FROM minha_tabela  WHERE coluna1 = 'valor1';

Para garantir todas estas transacoes nos files do banco;
commit;

DROP TABLE minha_tabela;

-- Para sair do contexto de um Pluggable Database (PDB) e voltar ao C
ontainer Database (CDB) no Oracle, você pode usar o seguinte comando:

ALTER SESSION SET CONTAINER=CDB$ROOT;

SHOW CON_NAME;

CON_NAME
------------------------------
CDB$ROOT

show pdbs;

CON_ID CON_NAME                       OPEN MODE  RESTRICTED
---------- ------------------------------ ---------- ----------
         2 PDB$SEED                       READ ONLY  NO
         3 ORCLPDB                        READ WRITE NO
         4 PDB1                           READ WRITE NO
         6 PDB3                           MOUNTED

-- Vamos tentar deletar agora o PDB1

DROP PLUGGABLE DATABASE pdb1 INCLUDING DATAFILES;

ERROR at line 1:
ORA-65025: Pluggable database PDB1 is not closed on all instances.

O erro ORA-65025 ocorre porque o Pluggable Database (PDB) que você está 
tentando excluir não está fechado em todas as instâncias do Oracle Database. 
Antes de excluir o PDB, você precisa garantir que ele esteja fechado 
em todas as instâncias. EM nosso ambiente temos apenas 1 instancia Oracle.

Para resolver isso, siga estas etapas:

Feche o PDB1:
ALTER PLUGGABLE DATABASE pdb1 CLOSE;

Verifique se o PDB1 está fechado em todas as instâncias:

SELECT NAME, OPEN_MODE FROM V$PDBS WHERE NAME = 'PDB1';

Certifique-se de que o OPEN_MODE para o PDB1 seja MOUNTED ou CLOSED 
em todas as instâncias.

NAME
--------------------------------------------------------------------------------
OPEN_MODE
----------
PDB1
MOUNTED

OU RODE NOVAMENTE: 

show pdbs;

Exclua o PDB1:

DROP PLUGGABLE DATABASE pdb1 INCLUDING DATAFILES;

show pdbs;

    CON_ID CON_NAME                       OPEN MODE  RESTRICTED
---------- ------------------------------ ---------- ----------
         2 PDB$SEED                       READ ONLY  NO
         3 ORCLPDB                        READ WRITE NO
         6 PDB3                           MOUNTED

-- O PDB3 PODERÁ SER DELETADO, PORQUE ELE ESTÁ APENAS EM MOUNT E NAO ABERTO 
PARA USO.

DROP PLUGGABLE DATABASE pdb3 INCLUDING DATAFILES;

show pdbs;

    CON_ID CON_NAME                       OPEN MODE  RESTRICTED
---------- ------------------------------ ---------- ----------
         2 PDB$SEED                       READ ONLY  NO
         3 ORCLPDB                        READ WRITE NO

-- PODEMOS IR NO DIRETORIO E VERIFICAR QUE DENTRO DAS PASTAS NAO TEM MAIS 
DATAFILES E ASSIM PODEMOS DELETAR OS SUBDIRETORIOS REFERENTES
AOS PDBS NAO EXISTENTES MAIS.

C:\app\newpdbs\ORCL

DICA: SE ESTIVESSE TRABALHANDO COM O ORACLE NO LINUX OS COMANDOS 
SERIAM OS MESMOS, APENAS AO INVES DE SER C:\app\newpdbs\ORCL 
SERIA POR EXEMPLO /app/newspdbs/ORCL, por exemplo.

*** NAS AULAS DE LINUX VAMOS DAR ALGUNS EXEMPLOS A MAIS SOBRE ESTE TEMA.

------------------------------------------------------------------------------

------------------------ VAMOS INICIAR AGORA UM NOVO TEMA, 
QUE PARA QUEM É DBA SQL SERVER, MYSQL E POSTGRESQL VAI VER QUE 
É UM POUCO DIFERENTE

USERS E SCHEMAS

No Oracle, "users" e "schemas" são dois conceitos relacionados, mas distintos:

Users (Usuários):
Os usuários no Oracle são entidades que possuem uma conta de acesso 
ao banco de dados. Cada usuário tem um nome de usuário e uma senha associados, 
e essas credenciais são usadas para autenticação no banco de dados. 
Os usuários podem se conectar ao banco de dados e executar operações, 
como consultar dados, 
inserir informações, criar objetos (tabelas, índices, etc.) e executar 
outras ações autorizadas com base nos privilégios concedidos a eles. 
Cada usuário tem seu próprio espaço de esquema no banco de dados.

Schemas (Esquemas):
Em termos de banco de dados Oracle, um esquema é uma coleção de objetos 
de banco de dados pertencentes a um usuário específico. 
Quando um usuário é criado no Oracle, é automaticamente criado um espaço 
de esquema associado a esse usuário. Esse espaço de esquema contém tabelas, 
índices, procedimentos, funções e outros objetos de banco de dados 
criados pelo usuário. Cada usuário tem seu próprio esquema, que atua como 
um contêiner para organizar e gerenciar seus objetos de banco de dados. 
Os objetos de diferentes esquemas podem ter o mesmo nome, mas pertencem 
a usuários diferentes, evitando conflitos.

Em resumo, os usuários são entidades que têm contas de acesso 
ao banco de dados, enquanto os esquemas são espaços de armazenamento 
e organização de objetos 
de banco de dados pertencentes a usuários específicos. 
É uma abordagem para garantir a segurança, separação e gerenciamento 
adequado dos dados e objetos em um banco de dados Oracle.

É uma abordagem um pouco diferente do que já viu em outros bancos de dados 
como sql server e mysql, por exemplo. No oracle, voce cria um user 
e um schema com o mesmo comando:
create user

A confusão se dá quando cria um user nomeando como uma pessoa fisica, 
e precisaria criar um nome generico que serviria por exemplo como um 
banco de dados para ser usado por um aplicativo, porque ai
quando o usuario saisse da empresa, não poderia deletar este nome 
do banco de dados Oracle, porque teria objetos como tabelas que já estariam 
sendo utilisados por sistemas.

No oracle, voce poderia criar um user chamado CLIENTE que este user chamado 
CLIENTE, teria senha e poderia acessar e o mesmo irá virá um schema 
quando começar a criar objetos
dentro dele, como tabelas, views, sp, triggers, etc

No Oracle, o conceito de "criar um banco de dados" é um pouco diferente 
da maioria dos bancos de dados. No Oracle, o banco de dados é criado durante 
a instalação do software do Oracle Database. Voce verºa muita
documentacao falando de criacao de banco de dados Oracle, mas ai estará 
se referindo aos files do banco de dados do Oracle que ficam no disco ou mesmo
estarao se referindo aos CDBS e PDBS.

Após instalar o Oracle Database, você irá criar esquemas 
(espaços de armazenamento) dentro de um banco de dados existente (CDB ou PDB)
para organizar 
e gerenciar seus dados. Cada esquema é associado a um usuário específico 
e contém os objetos de banco de dados desse usuário, 
como tabelas, índices, etc.

A GROSSO MODO, VOCE PODE PENSAR EM USER/SCHEMA COM UM BANCO DE DADOS 
DO SQL SERVER OU DO MYSQL OU DO POSTGRESQL, MAS ESTE USER/SCHEMA DEVERIA 
TER UM NOME GENERICO COMO CLIENTES POR EXEMPLO
E NAO SE CHAMAR PEDRO POR EXEMPLO, E DEPOIS VOCE PODE CRIAR OUTRO 
USERS NO MESMO LOCAL CHAMADO PEDRO, MARIA E DAR DIREITO DE ACESSO A 
ESTE USER/SCHEMA CHAMADO CLIENTES, ENTENDEU?

VAMOS AOS EXEMPLOS

--

LAB

1 Crie uma conexao no SQL DEVELOPER e acesse com o usuário SYS. 
Veja que este já tem objetos proprios vinculados ao user/schema SYS. 
Poderiamos até mesmo criar tabelas
novas que ficaria sob este user/schemas. 

Agora, vá para o DOS como administrador e rode depois:

sqlplus sys as sysdba
pass:oracle123

ou apenas que o oracle irá pegar o user conectado e vai rodar como sys
sqlplus / as sysdba

2 Agora, como podemos criar um schema que teria a mesma lógica de um 
banco de dados, como já pode ter visto no sql server, mysql, postgresql.
Voce irá criar um user com um nome genérico que irá representar uma entidade, 
como nome de um sistema, um cliente, uma empresa, um departamento, etc
e depois poderá criar objetos dentro desta entidade logica e dar privilegios 
para outros usuários para acessar esta entidade. 
Neste momento este user se tornará 
um schema de forma automática.

show con_name;

alter session set container=ORCLPDB;

show con_name;

ALTER PLUGGABLE DATABASE ORCLPDB OPEN;
CREATE USER FINANCE IDENTIFIED BY fin123;

select username, account_status from dba_users where username = 'FINANCE';

3. Agora vamos tentar criar uma nova conexao no SQL DEVELOPER 
e vamos nos conectar com este user finance, SENHA fin123, 
HOSTNAME: coloque o nome da sua VM, no meu caso winvmoracle ou o ip da sua vm.
Para descobrir, vai no DOS DENTRO DA VM e rode hosthame ou ipconfig.
Nao selecione SID, mas sim Service NAME, porque queremos nos conectar
em um PDB especifico chamado ORCLPDB com o usuario FINANCE que foi 
criado neste PDB.

FAÇA UM TESTE DE CONEXAO. Irá receber um alerta de logon denied. 

ERROR!!!! 

DICA: NA VERDADE O SUPER USER SYS CRIOU O USER, MAS NÃO DEU NENHUM PRIVILEGIO 
PARA ESTE USER FINANCE REALIZAR UMA CONEXÃO NO PDB ORACLPDB.
ENTAO VAMOS RETORNAR A CONEXAO DO SYS E VAMOS DAR PRIVILEGIO PARA 
CONEXAO AO BANCO DE DADOS ORACLE E PARA PODER CRIAR OBJETOS.

show con_name;
GRANT ALL PRIVILEGES TO FINANCE;

AGORA TESTE NOVAMENTE A CONEXAO COM USER FINANCE.

Repare que agora conectou e o user/schema FINANCE ainda não tem objetos 
criados. Verifique Tables.


4. Vamos agora criar um novo user/schema usando o SQL DEVELOPER

Faca uma conexao com user SYS e rode:

show con_name;

Repare que está no CDB e precisamos mudar para o contexto do PDB ORCLPDB
para podermos criar um usuãrio normal dentro desse PDB, senao
teriamos que criar um usuario com prefixo c## e nao queremos criar user
dentro do CDB.

alter session set container=ORCLPDB;
show con_name;

Role até o link Other Users e vamos criar um usuario novo chamado 
RICARDOSILVA com senha a123

Vamos em Granted Roles e selecione o privilegio: CONNECT que 
dará direito do usuario se conectar na sessao e vá na aba SYSTEM PRIVILEGES
e de direito CREATE TABLE que dara direito de criar tabelas no PDB
conectado.

Clique no botao apply

O interessante é verificar
na documentacao Oracle as ROLES e privilegios existentes 
a medida do necessario
porque é um mundo de possibilidades.

Ex:
DBA
All system privileges WITH ADMIN OPTION

https://docs.oracle.com/en/cloud/paas/content-cloud/administer/resource-roles-permissions.html
https://docs.oracle.com/cd/A97630_01/server.920/a96521/privs.htm

-- continuando...

VAMOS CRIAR UMA NOVA CONEXAO PARA O RICARDOSILVA AGORA E VAMOS CRIAR 
UMA TABELA NOVA, E NESTE MOMENTO O RICARDOSILVA ALÉM DE USER, 
VIROU UM SCHEMA TAMBEM.
USER ricardosilva, SENHA a123, HOSTNAME: nomesuavm_ou_ip e 
Service Name: ORCLPDB 

Vamos agora criar uma tabela de forma grafica e inserir um dado 
e depois deletar o dado e deletar a tabela.
Para isto dentro da conexao RICARDOSILVA, clique botao direito do mouse
sobre tables e selecione new tables.
Deixe apenas o nome padrao TABLE1 E CLIQUE OK.
REPARE QUE FOI CRIADO UMA NOVA TABELA.

5. Agora vamos nos conectar com o user/schema FINANCE, vamos criar uma tabela 
chamada cliente com os campos matricula e nome E DE ok.

Vamos dar permissao de selecionar, inserir, atualizar e deletar 
para o user RICARDOSILVA. Para isto, clique com botao direito do mouse
sobre a tabela CLIENTE e selecione PRIVILEGE , GRANTS.
Na combo USers/Roles selecione o usuario RICARDOSILVA e
selecione abaixo os privilegios DELETE, INSERT, SELECT e UPDATE
e clique Apply.

Assim se este usuario se conectar diretamento no 
PDB ORCLPDB padrao existente
pelo sql developer ou outro aplicativo poderá fazer estas operações. 
Quando se trata de aplicaçöes, geralmente é criado um user/schema de serviço 
no banco, com as 
devidas permissões e a aplicação se conecta no banco de dados, 
usando este user/schema.

Mas antes de nos conectar como RICARDOSILVA, precisamos dar
permissao do user FINANCE PODER GRAVAR DADOS NO TABLESPACE USER.
AINDA VAMOS CONVERSAR SOBRE TABLESPACE, APENAS RESUMINDO TABLESPACE
É UM CONTAINER LOGICO DO ORACLE QUE APONTA PARA DATAFILES QUE ESTAO NO 
DISCO, ENTAO DE FORMA INDIRETA ESTAMOS FALANDO ONDE OS DADOS QUE ESTARAO
EM UMA TABELA ESTARÁ, EM QUAL LOCAL FISICO DO DISCO E EM QUAL DISCO.
PARA ISTO, SE CONECTE COMO SYS, SELECIONE USER FINANCE, BOTAO DIREITO DO MOUSE
SELECIONE EDIT USER E NA ABA QUOTAS, MARQUE TABLESPACE USERS E CLIQUE APPLY.

Vamos agora na conexao RICARDOSILVA E VAMOS VER AS TABELAS. 
Ali só aparecerá as tabelas do user RicardoSILVA. Role a tela
até Others Users, selecione o user FINANCE e abra e veja que aparece
a tabela CLIENTE. Se clicar na tabela CLIENTE sera aberto janela
com abas onde poderá ver a estrutura e os dados de tabelas pertencentes
a outro schema e poderá inclusive incluir dados, selecionando a aba Data
inserindo valor para coluna MATRICULA E NOME E DEPOIS CLICANDO NO BOTAO
COMMIT.

Poderá ainda rodar comandos do tipo select, insert, delete e update
nesta tabela pertencente a outro esquema FINANCE, estando conectado no schema
RICARDOSILVA. VAMOS FAZER ESTE TESTE. Role a tela até o nome da conexao 
RICARDOSILVA, clique com botao direito do mouse e selecione RECONNECT
PARA ABRIR UMA JANELA PARA RODAR COMANDOS SQL.
RODE:
SELECT * FROM FINANCE.CLIENTE;

O USER RICARDOSILVA tem privilegio de select, porque foi dado 
este privilegio para ele. 
VAMOS REMOVER TODOS PRIVILEGIOS.

Vamos nos CONECTAR NOVAMENTE NA CONEXAO FINANCE 
E VAMOS REVOGAR OS PRIVILEGIO DADOS NA TABELA CLIENTE PARA RICARDOSILVA.
PARA ISTO, SELECIONE BOTAO DIREITO DO MOUSE A TABELA CLIENTE
NO USER/SCHEMA FINANCE e selecione PRIVILEGE, REVOKE.
NA COMBO USERS/ROLES selecione RICARDOSIVA E SELECIONE O CHECK
Revoke ALL E CLIQUE APPLY.

RETORNE A CONEXAO RICARDOSILVA E RODE NOVAMENTE:

SELECT * FROM FINANCE.CLIENTE;

ERRO: ORA-00942: table or view does not exist
00942. 00000 -  "table or view does not exist"


6. VAMOS NOS CONECTAR COMO SYS E VAMOS DAR ESTA PERMISSAO 
DE SELECT PARA O RICARDOSILVA MAS PARA QUALQUER TABELA DE QQ SCHEMA.
ESTE É UM COMANDO PODEROSO MAS QUE DEVE SER DADO COM MUITO CUIDADO.

No entanto, é importante ter em mente que conceder esse tipo de privilégio 
é uma prática de segurança questionável, pois permite ao usuário acessar 
todos os dados em todas as tabelas do banco de dados, 
o que pode representar um risco de segurança e violação de privacidade 
significativos. Portanto, é recomendável conceder privilégios de forma
 mais granular, concedendo apenas os privilégios necessários para 
tabelas específicas ou usando outras técnicas de segurança, 
como funções e papéis, para limitar o acesso do usuário aos dados 
necessários para realizar suas tarefas.

NA ABA DA CONEXAO SYS, RODE:

GRANT SELECT ANY TABLE TO "RICARDOSILVA" ;

RETORNE A CONEXAO DO RICARDOSILVA E RODE NOVAMENTE:
select * from finance.cliente;

OBS: NAO PRECISARIAMOS DAR PERMISSAO PARA LER TODAS AS TABELAS, 
MAS POR ENQUANTO, ESTAMOS APENAS ESQUENTANDO.

VAMOS AGORA TENTAR DAR INSERT, DELETE E UPDATE NESTA TABELA VIA COMANDO 
SQL, NA CONEXAO DO RICARDO.

insert into finance.cliente (MATRICULA, NOME) values (1, 'sandro silva');
update finance.cliente set MATRICULA = 2 where MATRICULA = 1;
delete from finance.cliente where MATRICULA = 1;

ERRO: LEMBRE-SE QUE RECEBEU PRIVILEGIO APENAS PARA SELECT. 
PRECISAMOS DAR PRIVILEGIOS PARA INSERT, UPDATE E DELETE, MAS PARA NAO DARMOS 
PRIVILEGIOS EM 
TODAS AS TABELAS COMO FIZEMOS COM O SELECT, VAMOS DAR APENAS NESTA TABELA 
E VAMOS APROVEITAR E REVOGAR O PRIVILEGIO QUE DEMOS PARA SELECT 
EM TODAS AS TABELAS.

VAMOS NA CONEXAO SYS E VAMOS REMOVER O PRIVILEGIO DO RICARDOSILVA DE DAR 
SELECT EM TODAS AS TABELAS DE TODOS OS SCHEMAS.

REVOKE SELECT ANY TABLE FROM "RICARDOSILVA" ;

VA NA CONEXAO RICARDOSILVA E TENTE RODAR NOVAMENTE:
select * from finance.cliente;

AGORA VAMOS NA CONEXAO FINANCE, QUE É DONO DO OBJETO TABELA CLIENTE, 
E VAMOS DAR PERMISSOES EXCLUSIVAS PARA O RICARDOSILVA PODER DAR SELECT, 
INSERT, UPDATE E DELETE

GRANT INSERT ON FINANCE.CLIENTE TO RICARDOSILVA;
GRANT SELECT ON FINANCE.CLIENTE TO RICARDOSILVA;
GRANT UPDATE ON FINANCE.CLIENTE TO RICARDOSILVA; -- EU PRECISO DAR PRIVILEGIO DE SELECT ANTES PORQUE PARA FAZER UPDATE, O COMANDO FAZ UM SELECT ANTES
GRANT DELETE ON FINANCE.CLIENTE TO RICARDOSILVA; -- EU PRECISO DAR PRIVILEGIO DE SELECT ANTES PORQUE PARA FAZER DELETE, O COMANDO FAZ UM SELECT ANTES

RETORNE NA CONEXAO RICARDOSILVA E RODE:

insert into finance.cliente (MATRICULA, NOME) values (1, 'sandro silva');
update finance.cliente set MATRICULA = 2 where MATRICULA = 1;
delete from finance.cliente where MATRICULA = 1;
COMMIT;

7. Vamos agora utilizar o outro PBD existente para criar um novo usuario
e tabela e vamos nos conectar neste novo PDB.

VAMOS NO SQLPLUS COMO SYS

show con_name;
show pdbs;

ALTER PLUGGABLE DATABASE PDB3 OPEN;
ALTER PLUGGABLE DATABASE ORCLPDB OPEN;

alter session set container=PDB3;

show con_name;
show pdbs;

-- Vamos criar um outro user com o mesmo nome e senha, do criado no 
   PDB ORCLPDB

CREATE USER FINANCE IDENTIFIED BY fin123;
GRANT ALL PRIVILEGES TO FINANCE;

select username, account_status from dba_users where username = 'FINANCE';

Agora vamos tentar criar uma nova conexao no SQL DEVELOPER 
e vamos nos conectar com este user finance, SENHA fin123, 
HOSTNAME: ipsuaVM ou coloque o nome do hostname 
da sua VM (vai no dos DENTRO DA VM e rode hosthame, NO MEU CASO winvmoracle) 
e SELECIONE A OPCAO SERVICE NAME: PDB3

FAÇA UM TESTE DE CONEXAO E VERIFIQUE QUE MESMO TENDO CRIADO
CONEXAO COM MESMO USER FINANCE E SENHA fin123, COMO ESTOU ACESSANDO
OUTRO PDB, NA TABELA NAO VAI APARECER A TABELA CLIENTE, PORQUE 
É UM PDB TOTALMENTE ISOADO, DENTRO DE UM MESMO CDB.

ENTAO, EM UM MESMO CDB, VOCE PODE TER MILHARES DE PDBS, NO MESMO SERVIDOR
OU EM SERVIDORES DIFERENTES, E CADA PDB PODE TER MILHARES DE SCHEMAS
SEPARADOS PERTENCENTES A APENAS UM PDB E PODEMOS ADMINISTRAR TODO
ESTE MUNDO DE PDBS E SCHEMAS NO SQL DEVELOPER DE UMA FORMA SIMPLES.

OBS:

PARA DELETAR UM USER FINANCE DE APENAS UM DOS PDBS, CONECTE
NO PDB ESPECIFICO PELO SQLPLUS OU NA CONEXAO SYS NO SQLDEVELOPER, 
COMO POR EXEMPLO PDB3 E SE NAO 
ESTIVER ABERTO TERIA QUE ABRIR:

alter session set container=PDB3;
ALTER PLUGGABLE DATABASE PDB3 OPEN;
show con_name;

VERIFIQUE A EXISTENCIA DO USUARIO:

select username, account_status from dba_users where username = 'FINANCE';

E DELETE O USUARIO/SCHEMA ESPECIFICO, MAS LEMBRE.SE QUE IRA DELETAR
OS OBJETOS PERTENCENTES AO USER/SCHEMA:

drop user finance;

-----------------------------------------------------------------------------------------

FIM










