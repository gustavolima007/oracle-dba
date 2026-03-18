
/*==================================================================================

Curso Oracle Completo
Instrutor: Sandro Servino
https://www.linkedin.com/in/sandroservino/?originalSubdomain=pt
https://www.udemy.com/user/sandro-servino-3/

-------   USERS, PRIVILEGIOS, ROLES, QUOTAS, tABLESPACE E ORACLE FLASHBACK --------

No Oracle Database, os privilégios são permissões que concedem aos usuários ou papéis a capacidade de executar determinadas 
ações em objetos do banco de dados, como tabelas, visualizações, 
procedimentos armazenados e assim por diante. 
Os privilégios controlam o acesso e as operações que os usuários podem 
realizar nos objetos do banco de dados. Aqui estão alguns dos privilégios 
comuns no Oracle:

SELECT: Permite aos usuários consultar os dados de uma tabela
 ou visualização.
INSERT: Permite aos usuários adicionar novas linhas a uma tabela.
UPDATE: Permite aos usuários modificar os dados existentes em uma tabela.
DELETE: Permite aos usuários excluir linhas de uma tabela.
ALTER: Permite aos usuários modificar a estrutura de um objeto, 
como adicionar ou remover colunas de uma tabela.
CREATE: Permite aos usuários criar novos objetos no banco de dados, 
como tabelas, visualizações, índices e assim por diante.
DROP: Permite aos usuários excluir objetos do banco de dados.
GRANT: Permite aos usuários conceder seus próprios privilégios 
a outros usuários.
REVOKE: Permite aos usuários revogar privilégios previamente concedidos 
a outros usuários.
EXECUTE: Permite aos usuários executar um procedimento armazenado ou função.
CREATE SESSION: Permite aos usuários criar sessao no banco de dados
para executar algum comando. 
CREATE VIEW: Permite aos usuários criar visualizações.
CREATE TABLE: Permite aos usuários criar tabelas.
CREATE PROCEDURE: Permite aos usuários criar procedimentos armazenados.
CREATE TRIGGER: Permite aos usuários criar gatilhos.

Lembre-se de que o Oracle Database oferece muitos outros privilégios e roles, 
e a lista pode variar com base na versão do Oracle e 
nas configurações específicas do banco de dados. 

Os administradores de 
banco de dados geralmente gerenciam os privilégios 
dos usuários para garantir a segurança e o acesso adequado aos dados.

==================================================================================*/

Compreendendo os privilégios e ROLES do usuário:

Um privilégio de usuário é um direito de executar um tipo específico 
de instrução SQL ou um direito de acessar o objeto de outro usuário. 
Os tipos de privilégios são definidos pela Oracle.

GRANT SELECT, INSERT, UPDATE, DELETE ON SCHEMAX.minha_tabela TO USER1;

--

LAB 1

As ROLES, por outro lado, são criadas por usuários (geralmente 
administradores) e são usadas para agrupar privilégios ou outras Roles.
 
Eles são um meio de facilitar a concessão de múltiplos privilégios 
ou Roles aos usuários.

Existe roles que já vem da propria Oracle. 

Para ver a lista rode o comamdo abaixo como SYS:

SELECT * FROM dba_roles;

PARA CRIAR UMA ROLE E DELETAR:

CREATE ROLE TESTE;

-- PARA VER AS ROLES CRIADAS 
SELECT * FROM dba_roles where ORACLE_MAINTAINED = 'N'; 

DROP ROLE TESTE;
SELECT * FROM dba_roles where ORACLE_MAINTAINED = 'N';

-------------------------------------------------------------------------------

No Oracle, SYSDBA e SYSOPER são privilégios especiais concedidos 
a usuários que necessitam de acesso e controle avançados sobre o banco 
de dados. Aqui está uma explicação sobre cada um:

SYSDBA (System Database Administrator):

O privilégio SYSDBA é o mais alto nível de privilégio no Oracle Database.
Os usuários com esse privilégio têm controle total sobre o banco de dados 
e podem executar qualquer operação, incluindo iniciar e parar o banco de 
dados, criar e excluir bancos de dados, realizar backup e recuperação, 
alterar parâmetros de inicialização, entre outras tarefas administrativas 
críticas.
Normalmente, somente administradores do sistema devem ter esse privilégio, 
pois ele confere poderes muito amplos sobre o banco de dados.
Mas no dia a dia deve evitar ficar se logando no banco de dados 
com o usuario SYS que tem este privilegio de ser sysdba.


SYSOPER (System Operator):

O privilégio SYSOPER é um nível de privilégio mais restrito do que SYSDBA, 
mas ainda concede acesso a operações importantes de administração.
Os usuários com esse privilégio podem executar tarefas como iniciar 
e parar o banco de dados, montar e desmontar bancos de dados, 
fazer backup e recuperação, mas não têm permissão para realizar tarefas 
que exigem privilégios de SYSDBA, como criar ou excluir bancos de dados.
Geralmente, SYSOPER é concedido a usuários que precisam realizar 
operações de manutenção do banco de dados, mas não têm permissão para 
executar operações administrativas críticas.

Esses 2 privilégios são essenciais para garantir a segurança e a integridade 
dos dados no Oracle Database, e devem ser atribuídos com cuidado 
para evitar o uso inadequado ou indevido.

SAO PRIVILEGIOS ESPECIAIS COMO OUTROS, MAS NAO SAO ROLES.
Podemos dar privilegio de sysoper ou sysdba usando o comando
GRANT estando logado com usuario com privilegio de SYSDBA.

LAB

GRANT SYSDBA TO CLIENTE;

DICA: COM A VIEW ABAIXO PODEMOS VER OS PRIVILEGIOS SUPER ESPECIAIS 
DOS USUARIOS QUE RECEBERAM ALGUM SYSTEM PRIVILEGIO.

SELECT *
FROM   v$pwfile_users
WHERE  username = 'CLIENTE';

REVOKE SYSDBA FROM CLIENTE;

SELECT *
FROM   v$pwfile_users
WHERE  username = 'CLIENTE';

VOCE AINDA PODE DAR ESTE PRIVILEGIO PELO SQL DEVELOPER, MAS
PODE TER PROBLEMAS NAS FERRAMENTA DEPENDENDO DA VERSAO DO SQL DEVELOPER.

POR EXEMPLO, ROLE NA OPCOES DO MENU LATERIAL DIREITO NA CONEXAO SYS
SELECIONE A OPCAIO Other Users. Selecione user CLIENTE com 
botao direito do mouse, e selecione a opcao EDIT USER.

VEJA NA ABA GRANTED ROLES QUAIS SAO AS ROLES PADROES EXISTENTE E VEJA
QUE NAO EXISTE ROLE CHAMADA SYSDBA.

VA NA ABA System Privileges e veja que existe o privilegio SYSDBA E
SYSOPER QUE PODERA SER ATRIBUIDO AO USUARIO CLIENTE. Marque 
a opcao SYSDBA e cuidado com o privilegio Admin option porque se der
este privilegio ao CLIENTE, o usuario CLIENTE poderá dar este privilegio
de SYSDBA a qualquer outro usuario e voce como SYS poderá perder o controle.
Muitas empresas proibem que seja dado este privilegio para outros.

Marque como SYSDBA E CLIQUE APPLY. 

AGORA EDITE NOVAMENTE E VEJA QUE ESTE PRIVILEGIO NAO FICOU MARCADO PARA
REVOGAR, MAS RODE O COMANDO PARA VER SE ESTA COMO SYSDBA.

SELECT *
FROM   v$pwfile_users
WHERE  username = 'CLIENTE';

-- VAMOS NOVAMENTE REVOGAR APENAS ESTE PRIVILEGIO

REVOKE SYSDBA FROM CLIENTE;

SELECT *
FROM   v$pwfile_users
WHERE  username = 'CLIENTE';

-----

Basicamente existem 3 grupos de privilegios:

Privilégios do sistema (system privileges)
Privilégios de objeto (object privileges)
Roles (papéis) de usuários 

- Privilégios do sistema (system privileges):

Existem mais de 100 privilégios de sistema distintos. 
https://docs.oracle.com/en/database/oracle/oracle-database/18/dbseg/configuring-privilege-and-role-authorization.html#GUID-85D02716-BE4C-42E6-8C6F-BF4859120049

Cada privilégio de sistema permite que um usuário execute uma determinada 
operação de banco de dados ou classe de operações de banco de dados.

Os privilégios do sistema no Oracle concedem direitos administrativos 
e de controle em todo o banco de dados. 
Aqui estão outros exemplos dos principais privilégios do sistema 
no Oracle:

SYSBACKUP

O privilégio administrativo SYSBACKUP é usado para executar operações 
de backup e recuperação do Oracle Recovery Manager (RMAN) 
e/ou por meio do SQL*Plus.

CREATE DATABASE LINK:

Permite criar links de banco de dados para acessar objetos em bancos de 
dados remotos.

ALTER DATABASE:

Permite fazer alterações estruturais no banco de dados, como adicionar 
ou remover datafiles.

DROP ANY TABLE:

Permite excluir qualquer tabela no banco de dados.

CREATE ANY TABLE:

Permite criar tabelas em qualquer esquema no banco de dados.

SELECT ANY TABLE, INSERT ANY TABLE, UPDATE ANY TABLE, DELETE ANY TABLE:

Permitem executar as operações correspondentes em qualquer tabela no banco 
de dados.

GRANT ANY OBJECT PRIVILEGE:

Permite conceder qualquer privilégio em qualquer objeto a qualquer usuário.
Cuidado com esse privilegio.

ALTER SYSTEM:

Permite alterar configurações de sistema globais no banco de dados.

ADMINISTER DATABASE TRIGGER:

Permite criar e gerenciar triggers de banco de dados em qualquer schema.

EXECUTE ANY PROCEDURE:

Permite executar qualquer procedimento armazenado em qualquer esquema.

CREATE ANY DIRECTORY:

Permite criar diretórios do sistema de arquivos que podem ser usados 
para operações de I/O externo.

MANAGE TABLESPACE:

Permite gerenciar tablespaces, como criar, alterar e excluir tablespaces.

MANAGE SCHEDULER:

Permite gerenciar tarefas agendadas e recursos do Oracle Scheduler.

LOGMINING:

Permite acessar as operações registradas em logs de mineração de dados 
(Oracle LogMiner).

FLASHBACK ANY TABLE:

Permite executar operações de flashback (recuperação temporária) 
em qualquer tabela.

Lembre-se de que esses privilégios do sistema são extremamente poderosos 
e normalmente são concedidos apenas a 
administradores ou usuários de confiança com responsabilidades de alto 
nível no banco de dados. 
O uso indevido desses privilégios pode ter impactos graves na segurança 
e integridade do banco de dados.

-------------------------------------------------------------------------

- Privilégios de objeto

Cada tipo de objeto possui privilégios diferentes associados a ele. 
Você pode especificar ALL[ PRIVILEGES] para conceder ou revogar todos 
os privilégios de objeto disponíveis para um objeto. 

ALL não é um privilégio; em vez disso, é um atalho ou uma forma de 
conceder ou revogar todos os privilégios de objeto 
com uma palavra em instruções GRANT e REVOKE. 

Observe que se todos 
Se os privilégios de objeto forem concedidos usando o ALL, os privilégios 
individuais ainda poderão ser revogados. Da mesma forma, todos os 
privilégios concedidos individualmente podem ser revogados 
especificando ALL.

--------------------------------------------------------------------------

- Roles de usuários

Uma role agrupa vários privilégios e roles, para que possam ser concedidos 
e revogados pelos usuários simultaneamente. 

Uma role deve ser habilitada para um usuário antes de poder ser usada 
pelo usuário. A Oracle fornece algumas roles predefinidas para ajudar na 
administração do banco de dados. Essas roles são definidas 
automaticamente para bancos de dados Oracle quando você executa os scripts 
padrão que fazem parte da criação do banco de dados Oracle. 

Alguns exemplo de ROLES pré definidas:
SELECT * FROM dba_roles where ORACLE_MAINTAINED = 'Y';

CONNECT - Inclui os seguintes privilégios de sistema: 
ALTER SESSION, CREATE CLUSTER, CREATE DATABASE LINK, CREATE SEQUENCE, 
CREATE SESSION, CREATE SYNONYM, CREATE TABLE,CREATE VIEW

RESOURCE - Inclui os seguintes privilégios de sistema: 
CREATE CLUSTER, CREATE INDEXTYPE, CREATE OPERATOR, CREATE PROCEDURE, 
CREATE SEQUENCE, CREATE TABLE, CREATE TRIGGER,CREATE TYPE

DBA - Todos os privilégios do sistema 
WITH ADMIN OPTION (possibilidade de quem receber esta ROLE, 
passar a mesma role de DBA para outro, entao cuidado com a clausula 
with admin option.

-- *******************************************************************************

OBS:
No contexto do Oracle Database, o privilégio CREATE SESSION e ROLE CONNECT 
estão relacionados à capacidade de 
um usuário se conectar ao banco de dados, mas eles têm significados 
ligeiramente diferentes:

CREATE SESSION: 

Este privilégio permite que um usuário crie uma nova 
sessão no banco de dados. Uma sessão é uma conexão 
individual estabelecida por um usuário ao banco de dados. 

O privilégio CREATE SESSION permite que um usuário estabeleça 
uma conexão com o banco de dados, mas não concede acesso a nenhum objeto 
específico no banco de dados. Ou seja, um usuário 
com esse privilégio pode se autenticar no banco de dados e iniciar uma 
sessão, mas ainda precisa de outros privilégios 
para realizar ações em objetos como tabelas, visualizações, 
procedimentos etc.

CONNECT: 

A CONNECT é um ROLE mais antigo que inclui 
automaticamente o privilégio CREATE SESSION. 
Ele também permite que um usuário se conecte ao banco de dados. 
Historicamente, o privilégio CONNECT concede acesso 
adicional a alguns objetos de sistema, o que podia ser considerado uma 
falha de segurança. Devido a isso, 
a recomendação mais recente é usar o privilégio CREATE SESSION com outros
privilegios em nivel de objetos especificos(tabelas, view, sps,..)
em vez do privilégio CONNECT.

Depois de conceder o privilégio CREATE SESSION a um usuário, 
você precisará conceder privilégios adicionais para permitir
 que ele acesse objetos em outro schema, execute operações como 
SELECT, INSERT, UPDATE e DELETE em tabelas e visualizações. 
Aqui está um exemplo de como você pode conceder esses privilégios:

Suponha que você tenha um usuário chamado "USUARIO_A" 
com o privilégio CREATE SESSION, e você deseja permitir que esse 
usuário acesse objetos no schema "OUTRO_SCHEMA". 
Você também deseja permitir que o usuário execute operações de SELECT, 
INSERT, UPDATE e DELETE na tabela "TABELA_A" e na visualização 
"VISAO_A" dentro do "OUTRO_SCHEMA".

Conceda o privilégio SELECT, INSERT, UPDATE e DELETE na tabela "TABELA_A":

GRANT SELECT, INSERT, UPDATE, DELETE ON OUTRO_SCHEMA.TABELA_A 
TO USUARIO_A;

Conceda o privilégio SELECT na View "VISAO_A":

GRANT SELECT ON OUTRO_SCHEMA.VISAO_A TO USUARIO_A;

Lembre-se de que conceder privilégios de maneira criteriosa é importante 
para garantir a segurança e a integridade dos 
dados no banco de dados. Certifique-se de conceder apenas os privilégios 
necessários e considerar a implementação de 
princípios de menor privilégio para limitar o acesso aos dados 
somente ao que é necessário para realizar as tarefas específicas 
do usuário.

-- *******************************************************************************

-- Como mostrar todos os privilégios do banco de dados Oracle para um 
usuário

A recuperação de todos os privilégios de usuário no Oracle pode variar 
de uma tarefa simples usando uma consulta SQL básica até um script 
avançado.

Um administrador de banco de dados (DBA) para Oracle pode simplesmente 
executar uma consulta para visualizar as linhas em DBA_SYS_PRIVS, 
DBA_TAB_PRIVS e DBA_ROLE_PRIVS para recuperar informações 
sobre privilégios de usuário relacionados a system, tables e roles, 
respectivamente.

DBA_SYS_PRIVS:

Esta visualização lista os privilégios de sistema concedidos aos usuários 
e roles. 
Os privilégios de sistema são aqueles que concedem ações administrativas 
ou de controle em todo o banco de dados. 

Alguns exemplos incluem o privilégio SYSDBA, SYSOPER, 
CREATE DATABASE LINK, ALTER DATABASE e muitos outros. 
A visualização DBA_SYS_PRIVS mostrará quais usuários ou roles 
têm esses privilégios.

---------------------

LAB

- Por exemplo, um DBA que deseja visualizar privilégios 
system concedidos a todos os usuários emitiria a seguinte consulta:

SELECT
  *
FROM
  DBA_SYS_PRIVS;

LEMBRANDO:

DICA: COM A VIEW ABAIXO PODEMOS VER OS PRIVILEGIOS SUPER ESPECIAIS 
DOS USUARIOS QUE RECEBERAM ALGUM SYSTEM PRIVILEGIO.

SELECT *
FROM   v$pwfile_users
WHERE  username = 'CLIENTE';

A view DBA_SYS_PRIVS contém três colunas de dados:

GRANTEE é a role ou o usuário ao qual foi atribuído o privilégio.
PRIVILEGE é o privilégio atribuído.
with ADMIN_OPTION indica se o privilégio concedido também inclui a opção 
ADMIN, que é uma opcao critica, porque quem recebeu um privilegio, 
pode repassar a qualquer outro, o mesmo
privilegio recebido, e isto pode ser muito perigoso. Algumas empresas 
proibem dar este privilegio, porque pode-se perder o controle de 
permissoes dadas em cascata a quem nao deveria receber.

- Para determinar quais usuários têm acesso direto a uma tabela , 
usaremos a view DBA_TAB_PRIVS:

SELECT
  *
FROM
  DBA_TAB_PRIVS;

Você pode verificar a documentação oficial para obter mais informações 
sobre as colunas retornadas desta consulta, mas as colunas críticas são:

GRANTEE é o nome do usuário com acesso concedido.
TABLE_NAME é o nome do objeto (tabela, índice, sequência, etc).
PRIVILEGE é o privilégio atribuído ao GRANTEE no objeto associado.

-Finalmente, a consulta DBA_ROLE_PRIVS tem muitas das mesmas informações, 
mas é aplicável a roles, onde a coluna GRANTED_ROLE especifica a
 role em questão:

SELECT
  *
FROM
  DBA_ROLE_PRIVS;

A visualização DBA_ROLE_PRIVS contém informações sobre os privilégios 
de função (role) concedidos a outros usuários e roles no banco de dados 
Oracle. Essa visualização é útil para entender quais roles 
foram concedidos a usuários ou a outras roles.

Aqui estão as colunas comuns que geralmente estão presentes na 
visualização DBA_ROLE_PRIVS:

GRANTEE: Este campo indica quem recebeu a concessão de privilégio 
de role. Geralmente, é um usuário ou uma role.

GRANTED_ROLE: Esta coluna mostra o nome do role que foi concedido.

ADMIN_OPTION: Esta coluna indica se a concessão de role tem a opção 
de administrador (YES) ou não (NO). 
Se YES, o grantee pode conceder ou revogar o role para outros 
usuários ou roles.

E SE EU QUISER VER OS PRIVILEGIOS DA ROLE PDB_DBA ?

Basta colocar a clausula WHERE

SELECT *
FROM DBA_TAB_PRIVS
WHERE grantee = 'PDB_DBA';

SELECT *
FROM DBA_SYS_PRIVS
WHERE grantee = 'PDB_DBA';


-- Se quiser ver as Roles e quais sao os usuarios que estao nesta roles.

SELECT
    r.role AS role_name,
    rp.grantee AS user_name
FROM
    dba_roles r
JOIN
    dba_role_privs rp
ON
    r.role = rp.granted_role
ORDER BY
    role_name, user_name;

-- SE QUISER VER QUAL ROLE O USER CLIENTE ESTÁ VIA CODIGO SQL.

SELECT
    r.role AS role_name,
    rp.grantee AS user_name
FROM
    dba_roles r
JOIN
    dba_role_privs rp
ON
    r.role = rp.granted_role
WHERE
    rp.grantee = 'CLIENTE'
ORDER BY
    role_name, user_name;

-- e fora isto, poderá ver no SQL DEVELOPER, ATRAVÉS DO MENU OTHERS USERS,
-- SELECIONE O USUARIO CLIENTE E SELECIONE EDIT USER E VEJA QUAL ROLE
-- ELE ESTÁ-

-- *******************************************************************************

LAB

Como conceder todos os privilégios a um usuário no Oracle

Primeiro, crie um novo usuário chamado super com uma senha usando 
a seguinte instrucao CREATE USER:

CREATE USER super IDENTIFIED BY abc123;

VAMOS VER AS PERMISSOES DO USER SUPER

SELECT
    grantee AS user_name,
    privilege
FROM
    dba_sys_privs
WHERE
    grantee = 'SUPER';

SE QUISER DAR TODOS OS PRIVILEGIOS PARA O USUARIO SUPER, 
use a instrução GRANT ALL PRIVILEGES:

GRANT ALL PRIVILEGES TO super; 

SELECT
    grantee AS user_name,
    privilege
FROM
    dba_sys_privs
WHERE
    grantee = 'SUPER' order by privilege ;

-- Se quisermos remover todos os privilegios dados ao usuario SUPER:

revoke all privileges from super; 

SELECT
    grantee AS user_name,
    privilege
FROM
    dba_sys_privs
WHERE
    grantee = 'SUPER' order by privilege ;

-- obs: voce ate consegue remover todos os seus proprios privilegios, 
-- estando na sessao super, mas nao consegue se dar todas as permissoes
-- porque voce mesmo removeu todos os seus 
-- proprios privilegios, inclusive se tentar rodar novamente o comando 
-- revoke
-- vai ter falha devido a falta de permissao.

VAMOS DELETAR ESTE USER SUPER

DROP USER SUPER;

-- ------------------------------------------------------


LAB

-- CONECTE COMO SYS - (sysdba)

-- Vamos criar um novo user e uma nova tabela no schema livraria.

CREATE USER teste IDENTIFIED BY a123;

ERRO: SE DER UM ERRO 
*Cause:    There is already a user or role with that name.

É PORQUE UM USER OU MESMO ROLE CHAMADO TESTE JÁ EXISTE.
Neste caso o ideal seria mudar o nome do user TESTE, MAS
VAMOS DELETAR A ROLE TESTE EXISTENTE.

DROP ROLE TESTE;

E VAMOS CRIAR NOVAMENTE O USER TESTE:

CREATE USER teste IDENTIFIED BY a123;
 
-- VAMOS DAR DIREITO DESTE USUARIO ABRIR UMA SESSAO DENTRO DO BANCO 
-- PARA PODER RODAR COMANDOS SQL

GRANT CREATE SESSION TO teste; 

SE VOCE NAO CRIOU O SCHEMA LIVRARIA, NO SCRIPT3, VAMOS CRIAR AGORA:

CREATE USER LIVRARIA IDENTIFIED BY a123;

Poderiamos já criar as tabelas como SYS dentro do user/SCHEMA livraria 
desta forma:

CREATE TABLE livraria.minha_tabela2 (
    id INT,
    nome VARCHAR2(50)
);

INSERT INTO livraria.minha_tabela2(ID, NOME) VALUES (1, 'PEDRO SILVA');
COMMIT;

-- se der erro que nao TEM PRIVILEGIO PARA extender O TABLESPACE ou seja, 
-- espaco disponivel
-- no file do disco para salvar dados, rode um dos comandos abaixo.

ALTER USER livraria QUOTA 10M ON USERS;  
-- da capacidade, do schema livraria ser expandido no tablespace 
-- e por consequencia nos files no disco em 10Mb
-- ou por exemplo poderia nao colocar um limite a quantidade de dados 
-- nesta tabela.

ALTER USER livraria QUOTA UNLIMITED ON USERS; 
- dar capacidade sem limite no file, ou seja, o limite sera o proprio
- disco onde está o datafile da tabela.

SELECT * FROM livraria.minha_tabela2;

----

-- SE CONECTE COMO LIVRARIA E RODE:

SELECT * FROM minha_tabela2;

OBS: VEJA QUE ESTA TABELA ESTÁ DENTRO DESTE SCHEMA.

AGORA CRIE UMA NOVA CONEXAO NO ORACLE COMO USER teste:

conexao: teste
user: teste
pass: a123
hostname: nomedasuavm
port:1521
SID:ORCLPDB

-- SE CONECTE COMO USER teste EXECUTE ESTE COMANDO:
SELECT * FROM livraria.minha_tabela2;

-- AGORA, RETORNE AO SYS e Dê permissões ao usuário teste na tabela criada:

GRANT SELECT, INSERT, UPDATE, DELETE ON livraria.minha_tabela2 TO teste;

-- AGORA RETORNE A CONEXAO teste e rode novamente:

SELECT * FROM livraria.minha_tabela2;

-- AGORA, VA NA CONEXAO LIVRARIA E RODE

REVOKE SELECT, INSERT, UPDATE, DELETE ON livraria.minha_tabela2 FROM teste;

-- AGORA VOLTE A CONEXAO TESTE E RODE:

SELECT * FROM livraria.minha_tabela2;

AGORA TENTE NA TESTE DAR GRANT:
GRANT SELECT, INSERT, UPDATE, DELETE ON livraria.minha_tabela2 TO teste; 

-- NAO VAI CONSEGUIR PORQUE TESTE NAO RECEBEU 
-- PRIVILEGIO PARA DAR ESTE GRANT NO SCHEMA LIVRARIA.

-- AGORA VOLTE A CONEXAO LIVRARIA OU SYS E DE O SEGUINTE PRIVILEGIO

GRANT SELECT (nome) ON livraria.minha_tabela2 TO teste;
ERRO

*** Apenas os privilégios de INSERÇÃO (INSERT), ATUALIZAÇÃO (UPDATE) 
e REFERÊNCIA (REFERENCES) 
podem ser concedidos em nível de coluna. Ao conceder o privilégio de 
INSERÇÃO em nível de coluna, você deve incluir todas as colunas 
obrigatórias (NOT NULL) na linha.

GRANT INSERT (nome), UPDATE (nome) ON livraria.minha_tabela2 TO teste;

-- o QUE PODE FAZER É CRIAR UMA VIEW COM A COLUNA QUE QUER DAR APENAS 
-- PRIVILEGIO DE SELECT E DAR PERMISSAO PARA O USUARIO ACESSAR ESTA UNICA 
-- COLUNA PELA VIEW.

CREATE or replace VIEW livraria.minha_view 
AS 
SELECT nome FROM livraria.minha_tabela2;

GRANT SELECT ON livraria.minha_view TO teste;

-- AGORA SE CONECTE COMO teste e rode:
select * from livraria.minha_view;

---------------------

LAB

-- Como dar privilegio, dando opcao de quem recebeu o privilegio, 
repassar para outros users?

Retorne na conexao SYS ou livraria e Conceda o privilégio de SELECT 
com a opção WITH GRANT OPTION para o usuário "teste"

GRANT SELECT ON livraria.minha_view TO teste WITH GRANT OPTION;

-- AGORA VÁ NA CONEXAO TESTE E DE A PERMISSAO ao USER FINANCE
-- para ter acesso na mesma view.

select * from livraria.minha_view;
GRANT SELECT ON livraria.minha_view TO FINANCE;

-- AGORA VA NA CONEXAO FINANCE e rode:
select * from livraria.minha_view;

-- AGORA REVOGUE A PERMISSAO DO USER TESTE, 
-- NA CONEXAO DO SYS OU LIVRARIA

REVOKE SELECT ON livraria.minha_view FROM teste;

-- AGORA VÁ NA CONEXAO TESTE E MESMO NA CONEXAO FINANCE,
 QUE RECEBEU A PERMISSAO DE TESTE E RODE:

SELECT * FROM livraria.minha_view;

REPARE O QUE ACONTECEU COM A PERMISSAO QUE TINHA SIDO DADO AO 
USER FINANCE PELO USER TESTE QUE PERDEU O PRIVILEGIO.
CUIDADO COM O PRIVILEGIO WITH GRANT OPTION;

---------------------------------------------------------------------------

LAB

-- Crie uma role como SYS e conceda permissões a todos os objetos:

CREATE ROLE role_finance;

GRANT SELECT, INSERT, UPDATE, DELETE, EXECUTE ON SCHEMA finance 
  TO role_finance;  -- VAMOS TENTAR DAR PERMISSAO PARA ROLE

-- VAMOS TENTAR DAR PERMISSAO EM TODOS 
-- OS OBJETOS DO SCHEMA FINANCE PARA USER CLIENTE.

GRANT SELECT, INSERT, UPDATE, DELETE, EXECUTE ON SCHEMA FINANCE TO CLIENTE; 

-- ERROR: ATE A VERSAO 21C NAO ERA POSSIVEL DAR PERMISSAO EM TODOS OS 
-- OBJETOS OU ROLES. OU VOCE TERIA QUE
-- DAR PERMISSAO EM TODOS OS TIPOS DE OBJETOS DE TODOS OS SCHEMAS
-- (ex: any tables, any views,...), O QUE NAO É NADA SEGURO, OU TABELA 
-- A TABELA DE UM SCHEMA, O QUE PODERIA DAR MUITO TRABALHO
-- E SE NO FUTURO APARECESSE UMA NOVA TABELA NO SCHEMA, O USUARIO 
-- NAO TERIA PERMISSAO AUTOMATICA NESTA NOVA TABELA.

**** NO ORACLE 23C FOI RESOLVIDO DESTA FORMA
-- Tables, views, materialized views
grant select any table on schema finance to role_finance;
grant insert any table on schema finance to role_finance;
grant update any table on schema finance to role_finance;
grant delete any table on schema finance to role_finance;

grant select any table on schema finance to CLIENTE;
grant insert any table on schema finance to CLIENTE;
grant update any table on schema finance to CLIENTE;
grant delete any table on schema finance to CLIENTE;
****
-- http://www.petefinnigan.com/weblog/archives/00001512.htm

-- ATE A VERSAO 21, SE PRECISAR DAR PERMISSÃO EM TODOS OS OBJETOS DE UM 
-- SCHEMA TERIA QUE RODAR UM CODIGO COMO ESTE
-- PARA NAO TER QUE FICAR COLOCANDO UMA LISTA DE NOME DE TABELAS, 
-- QUE PODERIA TER MILHARES DE TABELAS:

SET SERVEROUTPUT ON;

VA NA CONEXAO SYS NO SQL DEVELOPER 

-- SE FOR RODAR NO SQLPLUS: 

SQLPLUS SYS AS SYSDBA
PASS: Oracle123
alter session set container=ORCLPDB;

SELECT 'GRANT select,update,delete,insert ON ' 
  || x.owner ||'.'|| x.table_name || ' TO LIVRARIA;'
  FROM all_tables x
 WHERE x.owner = 'LIVRARIA';

-- PEGAR O RESULTADO E RODAR DE FORMA MANUAL:
-- OBS: O SCHEMA LIVRARIA JA TERIA ESTES PRIVILEGIOS NOS PROPRIOS OBJETOS
-- POR PADRAO, MAS APENAS PARA REALIZARMOS TESTES.

GRANT select,update,delete,insert ON LIVRARIA.AUTOR TO LIVRARIA;
GRANT select,update,delete,insert ON LIVRARIA.EDITORA TO LIVRARIA;
GRANT select,update,delete,insert ON LIVRARIA.LIVRO TO LIVRARIA;
GRANT select,update,delete,insert ON LIVRARIA.RELATION_8 TO LIVRARIA;
GRANT select,update,delete,insert ON LIVRARIA.MINHA_TABELA2 TO LIVRARIA;

PODERIA TAMBEM AO INVES DE DAR PERMISSAO EM UM USER ESPECIFICO, NO CASO
LIVRARIA, PODERIA RODAR O CODIGO PARA CRIAR OS GRANTS PARA A ROLE role_finance

-- Adicione o usuário "livraria" na role "role_finance" e assim este usuario 
-- terá todos os direitos dados a role.

GRANT role_finance TO livraria;

SELECT 'GRANT select,update,delete,insert ON ' 
  || x.owner ||'.'|| x.table_name || ' TO role_finance;'
  FROM all_tables x
 WHERE x.owner = 'LIVRARIA';

PEGUE O RESULTADO E RODE:

GRANT select,update,delete,insert ON LIVRARIA.AUTOR TO role_finance;
GRANT select,update,delete,insert ON LIVRARIA.EDITORA TO role_finance;
GRANT select,update,delete,insert ON LIVRARIA.LIVRO TO role_finance;
GRANT select,update,delete,insert ON LIVRARIA.RELATION_8 TO role_finance;
GRANT select,update,delete,insert ON LIVRARIA.MINHA_TABELA2 TO role_finance;

-- para confirmar os direitos

select * from  role_tab_privs where role = 'ROLE_FINANCE';
https://docs.oracle.com/en/database/oracle/oracle-database/19/refrn/ROLE_TAB_PRIVS.html#GUID-532CAADC-E968-474E-9072-7F36C1420F4F


-- IR NA CONEXAO LIVRARIA E RODAR:

SELECT * FROM LIVRARIA.MINHA_TABELA2;

DICA: O CODIGO PARECIDO PODERIA SER CRIADO PARA GERAR PERMISSAO
PARA ACESSAR VIEWS:

SELECT 'GRANT select,update,delete,insert ON ' 
  || x.owner ||'.'|| x.view_name || ' TO role_finance;'
  FROM all_views x
 WHERE x.owner = 'LIVRARIA';

RODE O SCRIPT RESULTADO:

GRANT select,update,delete,insert ON LIVRARIA.MINHA_VIEW TO role_finance;

E TAMBEM PODERIA SER USADO PARA DAR PERMISSAO EM SP

SELECT 'GRANT EXECUTE ON ' 
  || x.owner ||'.'|| x.object_name  || ' TO finance;'
  FROM  all_procedures x
 WHERE x.owner = 'LIVRARIA';

OBS: NAO APARECEU NENHUMA PROCEDURE PORQUE NAO TINHAMOS CRIADO NENHUMA 
PROCEDURE NO SCHEMA LIVRARIA, MAS SE QUISER TESTAR
ACESSE A CONEXAO SYS E RODE:

CREATE OR REPLACE PROCEDURE LIVRARIA.PROCEDURE1 AS 
BEGIN
  NULL;
END PROCEDURE1;

-- E DEPOIS RODE NOVAMENTE PARA GARANTIR TODOS OS DIREITOS DE EXECUTE:

SELECT 'GRANT EXECUTE ON ' 
  || x.owner ||'.'|| x.object_name  || ' TO finance;'
  FROM  all_procedures x
 WHERE x.owner = 'LIVRARIA';

GRANT EXECUTE ON LIVRARIA.PROCEDURE1 TO finance;


-- RETORNAR A CONEXAO SYS E RODE:

SELECT 'REVOKE select,update,delete,insert ON ' || x.owner ||'.'|| x.table_name || ' FROM LIVRARIA;'
  FROM all_tables x
 WHERE x.owner = 'LIVRARIA';

PEGAR O RESULTADO E RODAR DE FORMA MANUAL:

REVOKE select,update,delete,insert ON LIVRARIA.AUTOR FROM LIVRARIA;
REVOKE select,update,delete,insert ON LIVRARIA.EDITORA FROM LIVRARIA;
REVOKE select,update,delete,insert ON LIVRARIA.LIVRO FROM LIVRARIA;
REVOKE select,update,delete,insert ON LIVRARIA.RELATION_8 FROM LIVRARIA;
REVOKE select,update,delete,insert ON LIVRARIA.MINHA_TABELA2 FROM LIVRARIA;

TANTO NO SQLDEVELOPER QUANTO NO SQLPLUS VAI DAR ESTA MENSAGEM:

ERROR at line 1:
ORA-01927: cannot REVOKE privileges you did not grant

obs: existem dezenas de foruns sobre este problema, ou seja, nem mesmo
o SYS consegue revogar este tipo de privilegio especificos dados 
sobre os objetos de outros squemas.

Mas system privilegios consegue:

alter session set container=ORCLPDB;

 grant drop any table to finance;
 revoke drop any table from  finance;

e ALL PRIVILEGIOS sobre objetos consigo dar e revogar

 GRANT ALL ON LIVRARIA.AUTOR TO LIVRARIA;
 REVOKE ALL ON LIVRARIA.AUTOR FROM LIVRARIA;

ENTAO COMO FAZER ISTO ATÉ A VERSAO 21C, MESMO COMO SYS?

GRANT select,update,delete,insert ON LIVRARIA.AUTOR TO LIVRARIA;
REVOKE select,update,delete,insert ON LIVRARIA.AUTOR FROM LIVRARIA;

Neste caso eu teria que ir na sessao do proprio user para dar e remover
estas permissoes especificas de um outro user.

VA NA CONEXAO LIVRARIA E RODE OS GRANTS PARA DAR PERMISSAO PARA OUTRO USER.

GRANT select,update,delete,insert ON LIVRARIA.MINHA_TABELA2 TO TESTE;

VA NA CONEXAO TESTE E RODE:

SELECT * FROM LIVRARIA.MINHA_TABELA2

RETORNE A SESSAO LIVRARIA E RODE:

REVOKE select,update,delete,insert ON LIVRARIA.MINHA_TABELA2 FROM TESTE;

RETORNE A CONEXAO TESTE E RODE
SELECT * FROM LIVRARIA.MINHA_TABELA2

PARA ESTE TIPO DE PERMISSAO O USER LIVRARIA NAO PODERIA REMOVER A PERMISSAO
DELE MESMO:

VA NA CONEXAO LIVRARIA E RODE

REVOKE select,update,delete,insert ON LIVRARIA.AUTOR FROM LIVRARIA;

E VAMOS REVOGAR NOVAMENTE ESTES PRIVILEGIOS DO USER TESTE

GRANT select,update,delete,insert ON LIVRARIA.MINHA_TABELA2 TO TESTE;
REVOKE select,update,delete,insert ON LIVRARIA.MINHA_TABELA2 FROM TESTE;

VA NO USER TESTE E FACA O TESTE

SELECT * FROM LIVRARIA.MINHA_TABELA2;

-----------------------------

LAB

VA NA SESSAO SYS E RODE

REVOKE ALL ON LIVRARIA.MINHA_TABELA2 FROM TESTE;
REVOKE ALL ON LIVRARIA.AUTOR FROM TESTE;
REVOKE ALL ON LIVRARIA.LIVRO FROM TESTE;

VA NA SESSAO TESTE E RODE

SELECT * FROM LIVRARIA.MINHA_TABELA2;
SELECT * FROM LIVRARIA.AUTOR;
SELECT * FROM LIVRARIA.LIVRO;

AGORA AO INVES DE RODARMOS O CODIGO QUE FIZEMOS NO LAB ANTERIOR 
QUE PODERIA GERAR CENTENAS OU MILHARES DE LINHAS COM GRANTS, 
PODEMOS RODAR O CODIGO ABAIXO:

VA NA SESSAO SYS

SELECT owner, table_name FROM dba_tables WHERE owner='LIVRARIA';

BEGIN
  FOR R IN (SELECT owner, table_name FROM dba_tables WHERE owner='LIVRARIA') 
  LOOP
     EXECUTE IMMEDIATE 'grant select on '||R.owner||'.'||R.table_name||' 
       to TESTE';
  END LOOP;
END;

VA NA SESSAO TESTE E RODE:

SELECT * FROM LIVRARIA.MINHA_TABELA2;
SELECT * FROM LIVRARIA.AUTOR;
SELECT * FROM LIVRARIA.LIVRO;

DICA: PODERIA FILTRAR NA BUSCA DENTRO DO LOOP PARA TRAZER APENAS
ALGUMAS TABELAS OU EXCLUIR OUTRAS E ASSIM DARIA PERMISSAO APENAS NESTAS:

SELECT owner, table_name FROM dba_tables 
WHERE owner='LIVRARIA' AND TABLE_NAME LIKE '%LIVRO%';

E PODE CRIAR MESMO CODIGO PARA DAR PERMISSAO EM VIEWS E SPS, COMO VIMOS
ANTES APENAS MUDANDO O NOME DO OBJETO.

AGORA NO SYS TENTE RODAR

REVOKE SELECT ON LIVRARIA.AUTOR FROM TESTE;

e agora
REVOKE SELECT ON LIVRARIA.AUTOR FROM LIVRARIA;

EU DEI PERMISSAO PARA O USER TESTE ENTAO POSSO REVOGAR A MESMA PERMISSAO
DO USER TESTE E NAO DO LIVRARIA QUE EU NAO DEI ENTAO NAO POSSO REVOGAR 
ALGO QUE EU NAO DEI.

*Cause:    You can only revoke privileges you granted.
*Action:   Don't revoke these privileges.


-----------------------------------------------------------------------------------------------------------------

LAB

-- VA NA SESSAO CLIENTE E EXECUTE:

CREATE USER MARIARITA IDENTIFIED BY abc123;

-- AGORA VA NA SESSAO SYS E RODE

GRANT CREATE USER TO CLIENTE;

-- RETORNE PARA CLIENTE E RODE

CREATE USER MARIARITA IDENTIFIED BY abc123;
GRANT SELECT ON CLIENTE.CUSTOMER TO MARIARITA;

-- RODE O COMANDO ABAIXO.
-- VC NAO TEM PRIVILEIO RECEBIDO DE SYS OU LIVRARIA PARA DAR ACESSO A MARIARITA
-- EM UM OBJETO DE OUTRO SCHEMA

GRANT SELECT ON LIVRARIA.AUTOR TO MARIARITA; 

-- AGORA TENTE DELETAR O USUARIO QUE VOCE CRIOU.
-- VOCE NAO RECEBEU ESTE PRIVILEIO ESPECIFICO. 
DROP USER MARIARITA;

-- RETORNE AO SYS E RODE
GRANT DROP USER TO CLIENTE;

-- AGORA RETORNE AO CLIENTE E RODE
DROP USER MARIARITA;

-- VA NA CONEXAO SYS E RODE

CREATE USER PAULOSILVA IDENTIFIED BY abc123;

-- VA NA CONEXAO CLIENTE E RODE E VEJA QUE AGORA CONSEGUE DELETAR QUALQUER
-- USUARIO, MESMO QUE NAO TENHA SIDO CRIADO POR VOCE, ENTAO ESTE TIPO
-- DE SYSTEM PRIVILEGIO DEVE SER DADO SOMENTE A QUEM PODE DELETAR QUALQUER USER
-- DO PDB

DROP USER PAULOSILVA;

-- RETORNE AO SYS E RODE

CREATE USER PAULOSILVA IDENTIFIED BY abc123;
REVOKE DROP USER FROM CLIENTE;

-- RETORNE AO CLIENTE E RODE

DROP USER PAULOSILVA;

-------------------------------------------------------------------------------

LAB

GRANT CREATE TABLE, CREATE VIEW, CREATE PROCEDURE TO CLIENTE;

-- VÁ NA CONEXAO cliente E EXECUTE

CREATE TABLE cliente.TABELA66 (ID INT);

conseguiu porque tem este privilegio de criar tabela dentro do proprio schema
por padrao.

AGORA RETORNE AO SYS E REVOKE ESTA PERMISSAO

REVOKE CREATE TABLE FROM CLIENTE;

VA NO CLIENTE E RODE:

CREATE TABLE cliente.TABELA8 (ID INT);

RETORNE AO SYS E DE NOVAMENTE ESTE PRIVILEGIO

GRANT CREATE TABLE TO CLIENTE;

VA NO CLIENTE E RODE:

CREATE TABLE cliente.TABELA8 (ID INT);

-- AGORA TENTE CRIAR UMA TABELA COMO USER CLIENTE EM OUTRO SCHEMA

CREATE TABLE LIVRARIA.TABELA3 (ID INT);

nao conseguiu porque NAO FOI DADO PERMISSAO DE CRIAR TABELAS 
em um schema especifico.

-- PODERIA DAR CREATE ANY TABLE mas ai o usuario poderia crar tabela 
em qualquer schema. 

VA NO SYS E RODE:

GRANT CREATE ANY TABLE TO CLIENTE;

-- AGORA VA NO CLIENTE E RODE

CREATE TABLE LIVRARIA.TABELA45 (ID INT);
CREATE TABLE TESTE.TABELA45(ID INT);

-- AGORA NO SYS RODE:

GRANT CREATE TABLE ON "LIVRARIA" TO "CLIENTE";

*** ERRO. INFELIZMENTE ATÉ A VERSAO 21C NAO É POSSIVEL ESTE TIPO DE GRANT 
PARA UM USUARIO NORMAL. TERIA QUE DAR PRIVILEGIO DE DBA
PARA ESTE USUARIO PODER CRIAR TABELAS EM OUTROS SCHEMAS, 
OU DAR GRANT PARA ELE CRIAR TABELAS E OUTROS OBJETOS.

-- E SE QUISESSEMOS QUE O USUARIO TESTE PUDESSE CRIAR TABELA, 
-- DELETE, ETC EM QUALQUER SCHEMA E AINDA PASSAR ESTE PRIVILEGIO PARA OUTROS?

VA NA CONEXAO SYS E RODE:

-- SYSTEM PRIVILEGES
GRANT CREATE ANY TABLE TO "TESTE" WITH ADMIN OPTION;
GRANT DROP ANY TABLE TO "TESTE" WITH ADMIN OPTION;
GRANT CREATE ANY VIEW TO "TESTE" WITH ADMIN OPTION;

CUIDADO !!!! COM ESTE TIPO DE COMANDO, PORQUE AGORA, O SCHEMA/USER TESTE 
PODE CRIAR TABELAS E VIEWS EM QUALQUER SCHEMA DO BANCO ORACLE E PODERÁ DELETAR QUALQUER TABELAS TAMBEM 
EM QUALQUER SCHEMA E COM A WITH ADMIN OPTION PODERIA AINDA PASSAR ESTES PRIVILEGIOS 
PARA QUALQUER OUTRO USUARIO.

AGORA VAI NA CONEXAO TESTE E RODE

CREATE TABLE LIVRARIA.TABELA33 (ID INT);
DROP TABLE LIVRARIA.TABELA33;

E AGORA PARA TERMINAR VAMOS REVOGAR PERMISSAO DO CLIENTE DE CRIAR QUALQUER TABELA EM QUALQUER SCHEMA

REVOKE CREATE ANY TABLE FROM CLIENTE;

VA NO SCHEMA CLIENTE E TENTE CRIAR TABELAS

CREATE TABLE LIVRARIA.TABELA334 (ID INT);
CREATE TABLE CLIENTE.TABELA334 (ID int);

RETORNE AO SYS E RODE:

revoke create table FROM CLIENTE;

RETORNE AO CLIENTE E RODE:

CREATE TABLE CLIENTE.TABELA3344 (ID int);

--------------

LAB

-- VÁ NO SYS e dê permissão para todos os usuários do ORACLE para lerem 
-- todas as tabelas no schema "finance":

GRANT SELECT ON ALL TABLES IN SCHEMA finance TO PUBLIC;

*** ERROR, NOVAMENTE ATE A VERSAO 21C, no Oracle, não existe um comando 
direto para conceder permissões em todas as tabelas de um schema
a um usuário ou público em geral. Você precisa conceder permissões 
para cada tabela individualmente.

Para conceder permissões de SELECT em todas as tabelas do schema "finance" 
para todos os usuário do Oracle, atravé dO "PUBLIC" 
(o que permitiria a todos os usuários acessar essas tabelas), 
você precisaria usar um script para percorrer todas as tabelas 
e conceder as permissões.

A função PUBLIC é uma função especial que todo usuário do banco de dados 
herda implicitamente na criação. A documentação do Oracle afirma que a 
função PUBLIC é acessível a todos os usuários do banco de dados e, portanto, 
todos os privilégios e funções concedidos à função PUBLIC são acessíveis 
a todos os usuários do banco de dados. Embora um administrador possa 
emitir um comando para conceder ou revogar a função PUBLIC de um usuário 
específico, esses comandos não têm efeito prático; 
o usuário sempre terá essa função.

É interessante notar que a view DBA_ROLES não lista a função PUBLIC:

SELECT * FROM DBA_ROLES WHERE ROLE ='PUBLIC';

MAS OUTROS PODEM VERIFICAR QUE APARECEM NA MESMA TABELA, ENTAO
NAO PODEMOS CONSIDERAR QUE A ORACLE CONSIDERE O PUBLIC UMA ROLE

SELECT * FROM DBA_ROLES WHERE ROLE ='DBA';

No entanto, consultar a tabela SYS.USER$ mostra que PUBLIC e
xiste e seu valor type# de 0 indica que é uma função:

SELECT * FROM SYS.USER$ ;

ATENCAO

A função PUBLIC não deve ser usada para gerenciamento de privilégios de
usuário. Em outras palavras, nunca atribua um privilégio ou 
função a PUBLIC, a menos que a intenção seja conceder esses 
privilégios e funções a todos os usuários atuais do banco de dados e a 
quaisquer novos usuários que possam ser criados no futuro.

Aqui está um exemplo de como você pode fazer isso:

BEGIN
  FOR t IN (SELECT table_name FROM all_tables WHERE owner = 'FINANCE') 
  LOOP
    EXECUTE IMMEDIATE 'GRANT SELECT ON FINANCE.' || t.table_name || ' TO PUBLIC';
  END LOOP;
END;
/

CUIDADO !!! COM ESTE TIPO DE COMANDO QUE DA ACESSO A PUBLIC.

DICA: AGORA SE QUISERMOS VER OS PRIVILEGIOS CONCEDIDOS, RODE ESTE COMANDO:

SELECT * 
FROM all_tab_privs 
WHERE grantee = 'PUBLIC' 
AND table_schema = 'FINANCE' AND TYPE = 'TABLE';

E SE QUISERMOS REMOVER TODOS OS PRIVILEGIOS DE SELECT, RODE:

BEGIN
  FOR t IN (SELECT table_name FROM all_tables WHERE owner = 'FINANCE') 
  LOOP
    EXECUTE IMMEDIATE 'REVOKE SELECT ON FINANCE.' || t.table_name || ' FROM PUBLIC';
  END LOOP;
END;
/

SELECT * 
FROM all_tab_privs 
WHERE grantee = 'PUBLIC' 
AND table_schema = 'FINANCE' AND TYPE = 'TABLE';

DICA: Poderemos filtrar ainda mais no comando acima usando clausulas where 
para dar permissao, em tabelas especificas de um schema, 
ou filtrar por tablespace (iremos ver)
ou mesmo filtrar para dar acesso a tabelas de dois schemas como assim:
SELECT * FROM all_tables WHERE owner = 'FINANCE' or owner = 'LIVRARIA'; -- OU ASSIM
SELECT * FROM all_tables WHERE (owner = 'FINANCE' or owner = 'LIVRARIA') AND (TABLE_NAME LIKE '%MINHA_TABELA%');


--------------------------------------------------------------------------------------------

ROLE DBA

A role DBA (Database Administrator) no Oracle concede um conjunto abrangente 
de privilégios administrativos de alto nível 
que permitem a um usuário realizar uma variedade de tarefas de gerenciamento 
e administração do banco de dados. 
Aqui estão alguns dos principais privilégios que um usuário recebe ao ser 
adicionado à role DBA:

Rode estes comandos como SYSDBA no SQLPLUS:

set pagesize 50000;
set long 90000;
SELECT DBMS_METADATA.GET_GRANTED_DDL('ROLE_GRANT','DBA') from dual;
set long 90000;
SELECT DBMS_METADATA.GET_GRANTED_DDL('OBJECT_GRANT','DBA') from dual;
set long 90000;
SELECT DBMS_METADATA.GET_GRANTED_DDL('SYSTEM_GRANT','DBA') FROM dual;

- VEJA QUANTIDADE DE COISAS QUE QUEM RECEBE ROLE PRIVILEGIO PODE FAZER, ATÉ
-- MESMO NO SCHEMA SYS.

** CUIDADO COM ESTE PRIVILEGIO COM A OPCAO ADMIN OPTION, PORQUE O USER 
TESTE, PODERIA DAR PRIVILEGIO DBA PARA OUTROS.

VAMOS CRIAR UM USER NOVO

CREATE USER USERDBA1 IDENTIFIED BY abc123;

GRANT "DBA" TO USERDBA1 ;

GRANT "DBA" TO USERDBA1  WITH ADMIN OPTION;

FAÇA A CONEXÃO COMO USERDBA1 E RODE:

create table FINANCE.TT3 (id int);
drop table FINANCE.TT3;

CREATE USER NOVOUSER226 IDENTIFIED BY abc123;

-- RODE AGORA

DROP USER NOVOUSER226;

-- PARA REVOGAR RODE NO SYS E DEPOIS VEJA QUE A FUNCAO FOI RETIRADA.

REVOKE  "DBA" FROM USERDBA1 ;

-- E PARA DELETAR O USER

DROP USER USERDBA1;
ORA-01940: cannot drop a user that is currently connected
01940. 00000 -  "cannot drop a user that is currently connected"

VEJA QUE SE A SESSAO ESTIVER ABERTA NAO CONSEGUE DELETAR O USER.~
FECHE A SESSAO, DISCONECTE E DELETE NOVAMENTE.

Resumindo:

Essa função DBA foi criada pela Oracle antes dos conceitos do Princípio 
de Mínimo Privilégio e Arquitetura Zero Trust, NIST 800-53, NIST 800-171 
e por motivos de compatibilidade com versões anteriores ela não foi 
abandonada.

Recomendo NAO conceder essa função a qualquer usuário ou serviço, 
mas conceder apenas os privilégios que o usuário realmente necessita 
e protegê-los com uma senha ou outra forma de MFA.

OBS: OUTROS ROLES PARECIDOS

CDB_DBA
Fornece os privilégios necessários para administrar um CDB, 
como SET CONTAINER, SELECT ON PDB_PLUG_IN_VIOLATIONS 
e SELECT ON CDB_LOCAL_ADMIN_PRIVS E VARIOS OUTROS PRIVILEGIOS.
Esta função foi criada pela Oracle antes dos conceitos do Princípio 
de Mínimo Privilégio e Arquitetura Zero Trust, NIST 800-53, NIST 800-171 
e outros requisitos existirem e por razões de compatibilidade 
com versões anteriores ela não foi abandonada. Recomendo não conceder 
esta função a nenhum usuário ou serviço.

PDB_DBA
Concedido automaticamente ao usuário local que é criado quando você 
cria um novo banco de dados conectável (PDB) a partir do PDB inicial. 
Nenhum privilégio é fornecido com esta função.

Ao criar um CDB e pelo menos 1 PDB, o ORACLE cria os usuários conhecidos 
SYS e SYSTEM e o usuário PDBADMIN.

O USER PDBADMIN recebe automaticamente a role PDB_DBA

select con_id,grantee,granted_role from cdb_role_privs where grantee='PDBADMIN';

Quais privilégios estão contidos na função PDB_DBA?

select con_id,grantee,table_name,privilege from cdb_tab_privs where grantee='PDB_DBA';
----------------------------------------------------------

LAB

AUMENTANDO A SEGURANÇA DAS CONEXOES

-- CONECTANDO O ORACLE PELO PROMPT DOS

-- Para conectar sem password, com user do sistema operacional que no 
-- caso foi o user administrator do windows server que foi usado inclusive
-- no momento da instalacao do ORACLE e que criou o user sys e colocou a senha. 

ATENCAO: ESTE NAO É UM PROCEDIMENTO SEGURO E UMA BOA PRATICA.

sqlplus / as sysdba 

-- Conectando colocando a senha de forma manual, pelo terminal. 

sqlplus sys as sysdba

-- Passando a senha na chamada

sqlplus sys/Oracle123 as sysdba

SHO USER;
show pdbs;

    CON_ID CON_NAME                       OPEN MODE  RESTRICTED
---------- ------------------------------ ---------- ----------
         2 PDB$SEED                       READ ONLY  NO
         3 ORCLPDB                        READ WRITE NO
         6 PDB3                           MOUNTED

No nosso caso o nome do pdb é "ORCLPDB".

exit

O comando sqlplus / as sysdba é usado para iniciar o utilitário SQLPlus 
no Oracle Database com privilégios de administrador 
do sistema (SYSDBA). 

Aqui está o que cada parte do comando faz:

sqlplus: É o comando que inicia o utilitário SQL*Plus.
/: Isso é usado em substituicao ao user do Oracle, indicando que você deseja 
se conectar ao banco de dados usando autenticação do sistema operacional. 
A autenticação operacional permite que você se conecte sem fornecer um nome 
de usuário e senha. No entanto, isso só é possível se 
você estiver executando o comando a partir da máquina onde o Oracle Database 
está instalado E COM USER COM ALTO PRIVILEGIO COMO UM ADMIN LOCAL DO WINDOWS SERVER
MAS NAO É UMA BOA PRATICA.

as sysdba: Isso indica que você deseja se conectar com privilégios de 
administrador do sistema (SYSDBA). 
Os privilégios SYSDBA concedem um nível elevado de acesso ao banco de dados, 
incluindo a capacidade de realizar tarefas de administração críticas.
Quando você executa o comando sqlplus sys as sysdba, o SQL*Plus será iniciado 
e você será conectado ao 
banco de dados como o usuário SYS com privilégios de administrador do sistema. 
Isso permite que você execute tarefas de administração, como criar usuários, 
alterar configurações 
do sistema, realizar backup e recuperação, entre outras operações avançadas.

Lembre-se de que o uso do privilégio SYSDBA deve ser feito com extrema 
cautela, pois você terá acesso 
a operações que podem afetar a estabilidade e a segurança do banco de dados. 
Certifique-se de estar 
ciente das ações que está executando e de ter as permissões necessárias 
para fazê-lo.

Eu poderia me conectar como user teste no sistema operacional desta forma:

sqlplus teste/a123@orclpdb

ERROR:
ORA-12154: TNS:could not resolve the connect identifier specified

Existe tanto no windows quanto no linux um arquivo de controle 
que indica quais bancos de dados podem ser acessados como um servico e
o windows e o linux precisa saber onde este arquivo esta no disco.

va no windows server e pesquie VARIABLES
SELECIONE EDIT THE SYSTEM ENVIRONMENT VARIABLES
CLIQUE NO BOTAO ENVIRONMENT VARIABLES
SELECIONE O QUADRO SYSTEM VARIABLE
CRIE UMA VARIAVEL NOVA CHAMADA TNS_ADMIN
CLIQUE EM BROWSE DIRECTORY E SELECIONE:
C:\app\administrator\product\21\dbhome_1\network\admin\sample
OU EM VARIABLE VALUE COLOQUE C:\app\administrator\product\21\dbhome_1\network\admin\sample
OBS: CHECK SE ESTE SEU DIRETORIO EXISTE E SE O 

E CRIE UM NOVO ARQUIVO tnsnames com este conteudo:

LISTENER_ORCL =
  (ADDRESS = (PROTOCOL = TCP)(HOST = winvmoracle)(PORT = 1521))

ORCL =
  (DESCRIPTION =
    (ADDRESS = (PROTOCOL = TCP)(HOST = winvmoracle)(PORT = 1521))
    (CONNECT_DATA =
      (SERVER = DEDICATED)
      (SERVICE_NAME = orcl)
    )
  )

ORCLPDB =
  (DESCRIPTION =
    (ADDRESS = (PROTOCOL = TCP)(HOST = winvmoracle)(PORT = 1521))
    (CONNECT_DATA =
      (SERVER = DEDICATED)
      (SERVICE_NAME = orclpdb)
    )
  ) 

alterando o HOST para localhost tambem funcionaria:

LISTENER_ORCL =
  (ADDRESS = (PROTOCOL = TCP)(HOST = localhost)(PORT = 1521))

ORCL =
  (DESCRIPTION =
    (ADDRESS = (PROTOCOL = TCP)(HOST = localhost)(PORT = 1521))
    (CONNECT_DATA =
      (SERVER = DEDICATED)
      (SERVICE_NAME = orcl)
    )
  )

ORCLPDB =
  (DESCRIPTION =
    (ADDRESS = (PROTOCOL = TCP)(HOST = localhost)(PORT = 1521))
    (CONNECT_DATA =
      (SERVER = DEDICATED)
      (SERVICE_NAME = orclpdb)
    )
  ) 

O arquivo tnsnames.ora é utilizado para armazenar os nomes dos bancos 
de dados para que um user consiga conectar-se 
ao servidor Oracle pelo sqlplus.

- Vamos nos conectar novamente:

sqlplus teste/a123@orclpdb
show user;
exit

obs: se nao funcionou de um boot no server.

Vamos novamente tentar nos conectar novamente como sysdba sem login e senha de um 
user do banco de dados Oracle, usando apenas o login conectado no windows server
sqlplus / as sysdba

AGORA VC AUMENTOU A CAMADA DE SEGURANÇA, PORQUE DEVIDO A VARIAVEL TNS_ADMIN
O ORACLE ESTA VERIFICANDO UM ARQUIVO DE CONTROLE sqlnet.ora
QUE FICA NO MESMO DIRETORIO: C:\app\administrator\product\21\dbhome_1\network\admin\sample

Abra o arquivo sqlnet.ora em um editor de texto.

Localize a seção de autenticação: 
Dentro do arquivo sqlnet.ora, você deve procurar por uma seção que 
configura a autenticação. 
Se essa seção não existir, você pode adicioná-la. 

Procure por algo como ou crie uma linha nova:

SQLNET.AUTHENTICATION_SERVICES= 

Mude a configuração de autenticação pelo user do SO: 

ALTERE PARA 
SQLNET.AUTHENTICATION_SERVICES= (NTS)

E ASSIM PODERÁ CONECTAR NO ORACLE SEM LOGIN DO ORACLE MAS
SIM DO USUARIO LOGADO NO WINDOWS SERVER

Salve o arquivo e reinicie o serviço Oracle em services do windows: 
Salve as alterações feitas no arquivo sqlnet.ora e 
reinicie o serviço do Oracle OracleServiceORCL para que as alterações 
entrem em vigor. fAZER ISTO FORA HORARIO DA PRODUCAO.
Caso o serviço não retorne, volte o backup que fez do arquivo 
sqlnet.ora, e de start no servico novamente.

RODE: 
sqlplus / as sysdba

Altere NTS para NONE para desabilitar a autenticação do sistema operacional. 
Isso impedirá que o usuário sys se conecte como sysdba sem senha.

SQLNET.AUTHENTICATION_SERVICES= (NONE)

Salve o arquivo e reinicie o serviço Oracle em services do windows: 
Salve as alterações feitas no arquivo sqlnet.ora e 
reinicie o serviço do Oracle OracleServiceORCL para que as alterações 
entrem em vigor. fAZER ISTO FORA HORARIO DA PRODUCAO.
Caso o serviço não retorne, volte o backup que fez do arquivo 
sqlnet.ora, e de start no servico novamente.

RODE: 
sqlplus / as sysdba

----

e PARA FECHAR VAMOS NOS CONECTAR COM USER SYS

sqlplus sys/Oracle123 as sysdba

-- e se eu quiser me conectar como o usuario teste, estando já conectado no SQLPLUS?
connect teste/a12
OU 
connect teste/a123
ERRO: SENHA ERRADA ou nao colocou PDB que tem existe como user e que teria direito de conectar

-- vamos entrar com a senha correta e indicar qual pdb
connect teste/a123@orclpdb
SHOW USER;

-- e se eu quiser voltar para sysdba?
connect sys as sysdba ou 
connect sys/Oracle123 as sysdba
password: (ENTER) ou digite a senha: oracle123
SHOW USER;

------------------------------------------------------------------------------------------------

QUOTES

-- VAMOS FALAR AGORA SOBRE QUOTAS

No contexto do Oracle Database, uma "quota" se refere à quantidade máxima de 
espaço de armazenamento em disco 
que um usuário ou esquema tem permissão para criar objetos como tabelas, 
indices, ... 
As quotas são uma maneira de controlar e limitar o espaço de armazenamento 
que cada usuário pode consumir no banco de dados.

Criar um usuário com limite de quota:

Se você deseja criar um usuário com uma quota de espaço limitada, você pode 
fazer isso durante a criação do usuário 
ou depois de já ter criado o usuário. 

Vou apresentar ambos os cenários.

SQLPLUS SYS AS SYSDBA
PASS Oracle123

show con_name;

-- VAMOS MUDAR A SESSAO AGORA PARA O PDB CRIADO NA INSTALACAO ORCLPDB
-- PARA CRIARMOS UM USER/SCHEMA NESTE PDB E NAO DENTRO DO CDB

alter session set container=ORCLPDB;

show con_name;

VAMOS CRIAR UM NOVO usuário/SCHEM LIMITANDO QUOTA DE DADOS EM 10 MBYTES 
NO DISCO:

CREATE USER nome_usuario IDENTIFIED BY senha123 DEFAULT TABLESPACE USERS 
 QUOTA 10M ON USERS;

OBS: MESMO QUE CRIE USER COM NOME MINUSCULO SERA CONVERTIDO PARA MAIUSCULO
E PRECISA PESQUISAR NAS TABELAS INTERNAS DESTA FORMA:

select username
 from dba_ts_quotas
 where username = 'NOME_USUARIO'
 order by username;

select username
 from dba_ts_quotas
 where username = 'nome_usuario'
 order by username;

-- E SE O USUARIO/SCHEMA PRECISAR AUMENTAR O TABALHO EM MBytes (M)
-- OU GBytes(G) para criar novos objetos ou inserir novos dados na tabelas?

ALTER USER nome_usuario QUOTA 20M ON USERS;

-- O COMANDO ABAIXO NOS AJUDA A VER QUANTO CADA USER/SCHEMA ESTÁ USANDO 
-- DAS TABLESPACES

select username, tablespace_name, MAX_BYTES/1024/1024 alocadoMB,
 bytes/1024/1024 usado_MB
 from dba_ts_quotas
 where username = 'NOME_USUARIO'
 order by username;

-- E se não quisermos mais limitar o tamanho do user/schema, ou seja, pode 
-- crescer até o tamanho do TABLESPACE, que pode estar alocado em um FILE
-- em um volume do disco, e resumindo poderá até mesmo encher o disco.

Ai neste caso, na criação do user/schema ou poderia alterar usando:

ALTER USER nome_usuario QUOTA UNLIMITED ON "USERS";

select username, tablespace_name, MAX_BYTES/1024/1024 alocadoMB,
 bytes/1024/1024 usado_MB
 from dba_ts_quotas
 where username = 'NOME_USUARIO'
 order by username;

-- E SE QUISER DELETAR

DROP USER nome_usuario;

---------------------------------------------------------------------------------------------------------------------------------------------


TABLESPACES

MAS AFINAL O QUE É TABLESPACE?
https://www.oracle.com/br/technical-resources/articles/tablespaces-concept-introduction.html

O Oracle armazena objetos como tabelas, indices, users,... e dados logicamente 
em tablespaces e fisicamente em arquivos de dados (datafiles). 
Apesar dos arquivos de dados e os tablespaces estarem muito 
"inter-relacionados", os mesmos possuem diferenças importantes:

Um banco de dados Oracle consiste em uma ou mais unidades de armazenamento 
lógicas denominadas tablespaces, 
que armazenam coletivamente todos os dados do banco de dados.

Cada tablespace em um banco de dados Oracle consiste em um ou mais arquivos 
denominados arquivos de dados (datafiles), 
que são estruturas físicas compatíveis com o sistema operacional no qual 
o Oracle é executado.

A melhor analogia para se explicar banco de dados, tablespace, 
arquivo de dados, tabelas e dados é a imagem de um fichário. 
Imagine um banco de dados como um fichário: as gavetas dentro do fichário 
são os tablespaces; 
as pastas nessas gavetas são os arquivos de dados; 
os papéis em cada pasta são as tabelas; 
a informação escrita no papel de cada pasta são os dados. 
https://www.webmundi.com/banco-de-dados/oracle/criacao-de-tablespaces-e-datafiles-no-oracle/

É aconselhável não misturar dados de aplicativos diferentes no mesmo tablespace. 
Então, ao criar tablespaces para seus aplicativos, dê a eles um nome 
descritivo (por exemplo, dados de um sistema 
de CLIENTES podem ser mantidos no tablespace CLIENTES). 

Tablespace armazena arquivos de dados (datafiles). O arquivo de dados costuma 
ter várias tabelas, mas nada impede 
que tenha uma só ou mesmo uma parte de uma tabela. Índices também podem ser 
colocados em tablespaces especificos. Poderia colocar tabelas 
em um tablespace em um disco f: e os indices em outro tablespace no disco g:. 
Isto poderia melhorias a performance de acesso e gravação nos discos,
minimizando a contenção, da gravação dos dados nas tabelas e nos indices 
ao mesmo tempo.

Geralmente quando criamos Tablespaces, em sistemas criticos com grandes tabelas,
colocamos em unidades de armazenamento 
diferente para buscar melhoria de performance de I/O, que é 
o principal custo em termos de performance de banco de dados. 

imagem: D:\Backups\videoscursoudemyBK\ORACLE\images\tablespaces.png

O que é tablespace de usuário (USERS)?

Quando um novo user/schema é criado no Oracle, ele tem um tablespace associado 
a ele como o local padrão para armazenar seus objetos (tabelas, índices, etc.). 
Isso é conhecido como o "tablespace padrão do usuário".

Por que é necessário dar privilégios em um tablespace para um usuário?

Para que um user/schema possa criar objetos (por exemplo, tabelas) dentro do 
banco de dados, ele precisa de um espaço de armazenamento 
adequado para esses objetos. Isso é feito concedendo ao usuário uma quota
ou um limite de espaço (em termos de tamanho em disco) em um tablespace.

Sem essa quota, o user/schema não terá espaço suficiente para criar objetos ou 
inserir dados, resultando em erros como o ORA-01950. 
Portanto, é necessário conceder ao user/schema uma quota no tablespace 
para permitir que ele crie objetos dentro do banco de dados.

Você pode conceder o privilégio de QUOTA de tablespace ao user/schema
como DBA ou sysdba usando o comando "ALTER USER" 
com a cláusula "QUOTA UNLIMITED ON". Dessa forma, o user/schema terá espaço 
ilimitado no tablespace especificado e poderá criar objetos sem restrições 
de tamanho.

É importante conceder o espaço necessário com cuidado, considerando os 
requisitos de armazenamento e 
o tamanho total do tablespace, para evitar problemas de espaço insuficiente 
no futuro.

LAB

* Vamos criar uma pasta no disco dentro da sua vm.
C:\oracle\clientestabelas\

Criando um Tablespace e Limitando o Espaço:

Para criar um tablespace e limitar a quantidade de espaço, definindo o 
local fisico onde determinados objetos irão ficar em qual disco. 

SQLPLUS SYS AS SYSDBA
PASS Oracle123

-- VAMOS MUDAR A SESSAO AGORA PARA O PDB CRIADO NA INSTALACAO ORCLPDB
-- PARA CRIARMOS NOVOS OBJETOS DENTRO DESTE PDB E NAO DENTRO DO CDB

alter session set container=ORCLPDB;

Você pode usar o seguinte comando SQL como SYSDBA:

CREATE TABLESPACE tablespace_clientes_loja1
 DATAFILE 'C:\oracle\clientestabelas\tbsclientes_loja1.dbf' SIZE 100M
 AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Neste comando, usei a opção "AUTOEXTEND" para permitir o aumento automático 
-- do tamanho do arquivo, 
-- "NEXT 10M" define o tamanho do próximo aumento e "MAXSIZE 500M" 
-- define o tamanho máximo que o arquivo de dados do tablespace pode atingir.

-- Verifique que já foi criado e alocado espaco no disco de 100M, 
em C:\oracle\clientestabelas, através de um arquivo tbsclientes_loja1.dbf

Agora, como por exemplo podemos criar tabelas no schema CLIENTE 
dentro do tablespace criado tablespace_clientes_loja1.

CREATE TABLE CLIENTE.TBEXEMPLO1
(ID INT,
 NOME VARCHAR(2))
TABLESPACE tablespace_clientes_loja1;

CREATE TABLE CLIENTE.TBaSERMOVIDA
(ID INT,
 NOME VARCHAR(2))
 TABLESPACE tablespace_clientes_loja1;

-- Veja, que as tabelas foram criadas no schema CLIENTE, 
-- em um tablespace diferente do padrão USERS.
-- Poderiamos criar agora novas tabelas neste tablespace especifico. 
-- POderiamos colocar por exemplo as maiores tabelas
-- que são muito acessados em um disco ultrarapido, apenas criando um novo 
-- tablespace apontando para este disco, 
-- ou mesmo poderiamos colocar dados historicos pouco usados, em um disco 
-- mais barato.

-- Se quiser ver em quais tablespaces estão as tabelas do Oracle

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE owner = 'CLIENTE';

Agora, vamos criar um novo user e uma nova tabela em um novo tablespace

CREATE TABLESPACE tbspace_users_clientes_loja1
 DATAFILE 'C:\oracle\clientestabelas\usersclientes_loja1.dbf' SIZE 15M
 AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

CREATE USER PEDROSILVA44
 IDENTIFIED BY senha
 DEFAULT TABLESPACE tbspace_users_clientes_loja1
 QUOTA 30M ON tbspace_users_clientes_loja1;

CREATE TABLE CLIENTE.TBEXEMPLO2
(ID INT,
 NOME VARCHAR(2))
 TABLESPACE tbspace_users_clientes_loja1;

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE owner = 'CLIENTE';

SELECT username, default_tablespace
 FROM dba_users
 WHERE username = 'PEDROSILVA44';

dica
Para alinhar as colunas ao exibir os resultados de consultas no SQL*Plus 
e limitar o tamanho das colunas, você pode usar o comando SET com a opção 
COLUMN. Aqui está um exemplo de como você pode fazer isso:

SET LINESIZE 100
SET PAGESIZE 100
COLUMN username FORMAT A20
COLUMN default_tablespace FORMAT A30;

SELECT username, default_tablespace 
FROM dba_users 
WHERE username = 'PEDROSILVA44';

SET LINESIZE 100: Este comando define o tamanho máximo da linha para 
100 caracteres. Isso significa que, ao exibir os resultados de uma consulta, 
o SQLPlus tentará ajustar as colunas para que a linha não exceda 100 caracteres.
Se uma linha for mais longa do que isso, o SQLPlus quebrará automaticamente 
a linha para que caiba dentro do limite definido.

SET PAGESIZE 100: Este comando define o tamanho máximo da página para 100 
linhas. Quando os resultados de uma consulta excedem 100 linhas, 
o SQL*Plus os exibirá em várias páginas, com cada página contendo no máximo 
100 linhas. 

COLUMN username FORMAT A20: Este comando define o formato da coluna username 
como uma string de até 20 caracteres. Ele especifica que, ao exibir os 
resultados da consulta, a coluna username deve ser ajustada para uma l
argura máxima de 20 caracteres. Se o conteúdo da coluna for mais longo do que 
isso, ele será truncado para se ajustar ao tamanho especificado.

COLUMN default_tablespace FORMAT A30: Este comando define o formato da 
coluna default_tablespace como uma string de até 30 caracteres. 
Da mesma forma que o comando anterior, ele especifica que a coluna 
default_tablespace deve ser ajustada para uma largura máxima de 30 caracteres 
ao exibir os resultados da consulta.

-- Pode ver também no sql developer, o user e a tabela, que estão 
-- no novo tablespace e a quota.

-- E se eu quiser mudar um objeto de um tablespace para outro?

Supondo que queira mudar a tabela que foi criada no inicio do LAB:

-- CREATE TABLE CLIENTE.TBaSERMOVIDA
-- TABLESPACE tablespace_clientes_loja1;

para o tablespace abaixo, porque o disco onde estava a tabela está quase 
cheio ou mesmo quero colocar a tabela em um tablespace que foi criado 
em um disco
novo comprado super ssd?

tbspace_users_clientes_loja1

-- para confirmar o tablespace que estava:

ATENCAO, QUE A TABELA FOI CRIADA COM letra a no nome da tabela TBaSERMOVIDA
mas precisa buscar nas tabelas internas com as letras em caixa alta

COLUMN table_name FORMAT A20
COLUMN tablespace_name FORMAT A30

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE owner = 'CLIENTE' AND TABLE_NAME = 'TBASERMOVIDA'; 

- Para mover uma tabela para um novo tablespace no Oracle, 
-- você pode usar o comando ALTER TABLE 
--  com a cláusula MOVE TABLE DE FORMA ONLINE. 

Aqui está como você pode fazer isso:

ALTER TABLE CLIENTE.TBaSERMOVIDA
 MOVE ONLINE TABLESPACE tbspace_users_clientes_loja1;

Para confirmar que foi alterada:

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE owner = 'CLIENTE' AND TABLE_NAME = 'TBASERMOVIDA'; 

OBS: 
Este comando irá mover a tabela TBaSERMOVIDA do tablespace 
tablespace_clientes_loja1 para o tablespace tbspace_users_clientes_loja1. 
Certifique-se de ter as permissões necessárias para executar essa operação, 
e o Oracle irá cuidar da transferência dos dados da tabela para o novo 
tablespace, SEM BLOQUEIOS ENQUANTO ESTIVER TRANSFERINDO,
e irá manter os indices atualizados e ONLINE através do uso da opcao ONLINE. 

Ainda poderiamos usar outras options como PARALLEL

A cláusula PARALLEL 4 especifica que a operação será executada em paralelo, ~
usando até 4 processos da CPUS para acelerar o processo.

ALTER TABLE CLIENTE.TBaSERMOVIDA
 MOVE ONLINE TABLESPACE TABLESPACE_CLIENTES_LOJA1
 PARALLEL 4;

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE owner = 'CLIENTE' AND TABLE_NAME = 'TBASERMOVIDA'; 

Você está instruindo o Oracle a dividir a tarefa de mover a tabela em até 
4 processos paralelos, 
permitindo que eles trabalhem simultaneamente para transferir os dados. 
Isso pode ser especialmente útil quando você está movendo uma tabela 
muito grande, pois a operação 
pode ser concluída mais rapidamente com a alocação de recursos paralelos 
(se tiver 4 cpus, poderá rodar este processo usando tempo das 4 cpus 
em paralelo, através de threads).

Lembre-se que tablespace é um container logico mas ele poderia estar
apontando para um datafile que estaria em outro disco, entao neste caso
tambem existiria uma movimentacao fisica no disco, movendo dados de um disco
para o outro disco, alem de apenas mover de datafile para outro datafile
se os 2 tablespaces estivessem no mesmo disco que de qq forma teria
uma movimentacao dos dados nos datafiles.

No entanto, a escolha do número de processos paralelos a serem usados 
depende do hardware, da carga do sistema 
e da configuração do banco de dados. É importante equilibrar o uso de recursos 
paralelos para não sobrecarregar o
 sistema ou consumir excessivamente os recursos do servidor (cpu). 
Portanto, você pode ajustar o valor "4" ou superior dependente do numero 
de CPUS que tenha seu servidor e do nivel do uso das mesmas
para atender às necessidades e às capacidades do seu ambiente específico.

Poderá ainda agendar para este processo ser rodado no final de semana 
ou de madrugada.

-- SE AINDA QUISER, PODERÁ COMPACTAR A TABELA ENQUANTO ESTIVER MOVENDO.
O parâmetro COMPRESS no comando ALTER TABLE indica que você deseja compactar 
a tabela após mover para o novo tablespace. A compactação de tabela é uma 
técnica que pode reduzir 
o espaço de armazenamento necessário pela tabela, especialmente útil para 
tabelas que possuem dados repetidos 
ou espaços não utilizados ou mesmo após uma grande quantidade de dados 
deletados (tipo mais de 50% de uma tabela grande), porque 
de fato o Oracle como os principais bancos nao deletam fisicamente os dados 
do disco, mas apenas marcam os locais onde os mesmos estavam
para poderem serem usados por outros dados, para ganhar performance 
em comandos como delete.

ALTER TABLE CLIENTE.TBaSERMOVIDA
 MOVE ONLINE TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1
 PARALLEL 4 COMPRESS;

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE owner = 'CLIENTE' AND TABLE_NAME = 'TBASERMOVIDA'; 

-- PARA VERIFICAR SE FOI COMPACTADA:

SELECT table_name, tablespace_name, compression
 FROM dba_tables
 WHERE owner = 'CLIENTE' AND TABLE_NAME = 'TBASERMOVIDA';

-- PARA REMOVER A COMPRESSAO, PODEMOS USAR ESTA CLAUSULA

ALTER TABLE CLIENTE.TBaSERMOVIDA
 MOVE ONLINE TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1
 PARALLEL 4 NOCOMPRESS;

SELECT table_name, tablespace_name, compression
 FROM dba_tables
 WHERE owner = 'CLIENTE' AND TABLE_NAME = 'TBASERMOVIDA';

DICA: LEMBRE-SE QUE AQUI ESTÁ RAPIDO, PORQUE A TABELA NAO TEM DADOS OU 
POUCOS DADOS. QUANDO REALIZAR ESTA OPERACAO, 
FAÇA SEMPRE UM BACKUP ANTES COMO GARANTIA E AGENDE PARA RODAR FORA DO 
HORARIO DO EXPEDIENTE.
NESTA AGENDA, PODE ESTAR A TAREFA BACKUP E DEPOIS O ALTER TABLE. 
IREMOS VER SOBRE AGENDA E BACKUPS MAIS A FRENTE.

-- e se eu quiser deletar um tablespace?

Se antes eu quiser ver se esta tablespace tem tabelas dentro:

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE tablespace_name = 'TBSPACE_USERS_CLIENTES_LOJA1';

-- TBASERMOVIDA, TBEXEMPLO2

-- OU MESMO SE FORAM CRIADOS USERS NESTA TABLESPACE:

SELECT username, default_tablespace
 FROM dba_users
 WHERE default_tablespace = 'TBSPACE_USERS_CLIENTES_LOJA1';

-- PEDROSILVA44, NOME_DO_USUARIO

DICA: PODERÁ MOVER AS TABELAS E USUARIOS PARA OUTRO TABLESPACE, 
COMO USERS POR EXEMPLO, ANTES DE EXCLUIR O TABLESPACE.

VOCE JA APRENDEU A MOVER TABELA DE TABLESPACE, MAS COMO PODEMOS MOVER UM USER?
COMO EU POSSO MOVER O USERNAME PEDROSILVA DO TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1
PARA O TABLESPACE TABLESPACE_CLIENTES_LOJA1?

ALTER USER PEDROSILVA44
 DEFAULT TABLESPACE TABLESPACE_CLIENTES_LOJA1
 QUOTA UNLIMITED ON TABLESPACE_CLIENTES_LOJA1; 
-- Isso permite que o usuário use espaço ilimitado no novo tablespace

SELECT username, default_tablespace
 FROM dba_users
 WHERE default_tablespace = 'TBSPACE_USERS_CLIENTES_LOJA1'; 
-- JA NAO ESTÁ MAIS NESTE TABLESPACE

-- NOME_DO_USUARIO

SELECT username, default_tablespace
 FROM dba_users
 WHERE default_tablespace = 'TABLESPACE_CLIENTES_LOJA1';

USERNAME             DEFAULT_TABLESPACE
-------------------- ------------------------------
PEDROSILVA44         TABLESPACE_CLIENTES_LOJA1


-- AGORA VAMOS TENTAR DELETAR A TABLESPACE TABLESPACE_CLIENTES_LOJA1
-- E O TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1, 
-- MAS AINDA TEMOS OBJETOS E USUARIOS LA DENTRO

SELECT username, default_tablespace
 FROM dba_users
 WHERE default_tablespace = 'TABLESPACE_CLIENTES_LOJA1';

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE tablespace_name = 'TABLESPACE_CLIENTES_LOJA1';

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE tablespace_name = 'TBSPACE_USERS_CLIENTES_LOJA1';

-- AGORA VAMOS DELETAR

DROP TABLESPACE TABLESPACE_CLIENTES_LOJA1;
DROP TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1;

ERROR:
Error report -
ORA-01549: tablespace not empty, use INCLUDING CONTENTS option
01549. 00000 -  "tablespace not empty, use INCLUDING CONTENTS option"

- PARA REMOVER UM TABLESPACE COM AS TABELAS VOCE ANTES TERIA QUE 
-- MOVER ESTES OBJETOS PARA OUTRO TABLESPACE COMO JA VIMOS.
- AGORA, VAMOS RODAR O PROXIMO COMANDO COM A CLAUSULA:  INCLUDING CONTENTS
- OBVIAMENTE TERÁ QUE TER PRIVILEGIOS.

DROP TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1 INCLUDING CONTENTS;
DROP TABLESPACE TABLESPACE_CLIENTES_LOJA1    INCLUDING CONTENTS;

-- VAMOS NOVAMENTE RODAR:

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE tablespace_name = 'TABLESPACE_CLIENTES_LOJA1';

SELECT table_name, tablespace_name
 FROM dba_tables
 WHERE tablespace_name = 'TBSPACE_USERS_CLIENTES_LOJA1';

-- AS TABELAS FORAM DELETADAS, INCLUSIVE PODERÁ VERIFICAR NO SQL DEVELOPER 
-- E RODANDO ESTE COMANDO:

SELECT table_name, tablespace_name, compression
 FROM dba_tables
 WHERE owner = 'CLIENTE';

-- AS TABELAS TBASERMOVIDA, TBEXEMPLO2 QUE ESTAVAM NO TABLESPACE 
-- FORAM DELETEDAS.

SELECT username, default_tablespace
 FROM dba_users
 WHERE default_tablespace = 'TABLESPACE_CLIENTES_LOJA1';

VEJA QUE SE TENTAR DELETAR VAI FALAR QUE NAO EXISTE O TABLESPALCE
DROP TABLESPACE TABLESPACE_CLIENTES_LOJA1    INCLUDING CONTENTS;

-- MAS O USER, COMO É UM SCHEMA NAO FOI DELETADO.

Para deletar user, teremos que usar o comando DROP USER.

DROP USER PEDROSILVA44;

SELECT username, default_tablespace
 FROM dba_users
 WHERE default_tablespace = 'TABLESPACE_CLIENTES_LOJA1';

-- E SE EU QUISER CRIAR UMA NOVA TABELA NESTE SCHEMA 
TBSPACE_USERS_CLIENTES_LOJA1 QUE FOI DELETADO?

CREATE TABLE CLIENTE.TBEXEMPLO2
 (ID INT,
 NOME VARCHAR(2))
 TABLESPACE tbspace_users_clientes_loja1;

-- ERROR, 00959. 00000 -  "tablespace '%s' does not exist"

-- POR CURIOSIDADE, ELE FOI LOGICAMENTE DELETADO, MAS NAO FISICAMENTE 
-- DELETADO DO DISCO C:\oracle\clientestabelas\usersclientes_loja1.dbf

------------------------------------

-- Mas se realmente quiser recriar tablespace logico com o mesmo nome, 
-- teria que deletar fisicamente o arquivo antes, porque se der o comando 
-- para recriar o tablespace logico vai dar um erro:

CREATE TABLESPACE tbspace_users_clientes_loja1
 DATAFILE 'C:\oracle\clientestabelas\usersclientes_loja1.dbf' SIZE 15M
 AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

ORA-01119: error in creating database file 'C:\oracle\clientestabelas\usersclientes_loja1.dbf'
ORA-27038: created file already exists

-- DELETE O ARQUIVO FISICAMENTE NO DISCO.
-- E AGORA PODE RECRIAR O TABLESPACE LOGICO.

CREATE TABLESPACE tbspace_users_clientes_loja1
 DATAFILE 'C:\oracle\clientestabelas\usersclientes_loja1.dbf' SIZE 15M
 AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- E AGORA PODERÁ CRIAR OBJETOS NELE NOVAMENTE:

CREATE TABLE CLIENTE.TBEXEMPLO2
(ID INT,
 NOME VARCHAR(2))
 TABLESPACE tbspace_users_clientes_loja1;

- SE RODAR ESTE COMANDO VAI VER QUE O TABLESPACE FOI CRIADO NO LOCAL 
-- SOLICITADO E PODERÃ CONFIRMAR COM O FILE EXPLORER

SELECT tablespace_name, file_name
 FROM dba_data_files
 WHERE tablespace_name = 'TBSPACE_USERS_CLIENTES_LOJA1';

----------

LAB

-- E SE QUISERMOS MUDAR O LOCAL FISICO DESTE TABLESPACE PARA OUTRO DIRETORIO, 
-- OU ATE MESMO OUTRO DISCO.
-- VAMOS SUPOR QUE QUEIRAMOS MUDAR O LOCAL FISICO E POR CONSEQUNCIA 
-- DOS SEUS OBJETOS INTERNOS PARA O C:\ORACLE

DICA:

VAMOS DAR SHUTDOWN

shu

Pluggable Database closed.
shu
Repare que fechamos o PDB corrente mas nao demos shutdown no Oracle
Este comando pode ser feito para fechar o PDB para manutencao especifico ou subir
backup e nao deixar nenhum user trabalhando nele.

Retorne para a conexao do SYS
connect sys as sysdba
Oracle123

show user;

shu

e agora vamos dar um startup no Oracle

startup

alter session set container=ORCLPDB;


-- PARA MUDAR O LOCAL FISICO DESTE TABLESPACE PARA OUTRO DIRETORIO, OU ATE MESMO
-- OUTRO DISCO.
-- VAMOS SUPOR QUE QUEIRAMOS MUDAR O LOCAL FISICO E POR CONSEQUENCIA DOS 
-- SEUS OBJETOS INTERNOS PARA O C:\ORACLE

Mover um tablespace, incluindo seus objetos internos, para um novo diretório 
ou disco no Oracle envolve algumas etapas específicas. 

Aqui estão os passos gerais que você pode seguir para realizar essa tarefa:

1. Crie um novo diretório ou disco: Certifique-se de que o novo diretório ou disco 
onde deseja mover o tablespace 
esteja disponível e configurado corretamente no sistema operacional.

Vamos criar um novo diretorio dentro da VM: C:\oracle\novoenderecoclientestabelas

2. Faça um backup do tablespace: Antes de realizar qualquer movimento, 
é importante fazer um backup completo do tablespace 
e seus objetos para garantir que você tenha uma cópia de segurança em caso de 
problemas.
* Vamos aprender a fazer backups nas próximas aulas, inclusive do tablespace.

3. Coloque o tablespace em modo offline: Você deve colocar o tablespace em modo 
offline 
para que nenhum objeto esteja acessível enquanto você move os arquivos de dados. 
Lembre-se de comunicar que isto
irá ocorrer para seus users e planeje para fazer fora da hora de produção

ALTER TABLESPACE tbspace_users_clientes_loja1 OFFLINE;

4. Mova os arquivos de dados: Copie os arquivos de dados associados ao tablespace 
para o novo diretório 
ou disco no sistema operacional usando comandos do sistema operacional.
No meu caso, irei copiar este arquivo 
C:\ORACLE\CLIENTESTABELAS\USERSCLIENTES_LOJA1.DBF para
C:\oracle\novoenderecoclientestabelas

5. Atualize o dicionário de dados: Depois de copiar os arquivos de dados, 
você precisa atualizar o dicionário 
de dados Oracle para refletir a nova localização dos arquivos. 
Você pode fazer isso com o comando ALTER TABLESPACE.

ALTER TABLESPACE tbspace_users_clientes_loja1 
 RENAME DATAFILE 'C:\ORACLE\CLIENTESTABELAS\USERSCLIENTES_LOJA1.DBF' 
 TO 'C:\oracle\novodir\USERSCLIENTES_LOJA1.DBF';
 
Confirme se foi alterado logicamente o local fisico onde o Oracle irá 
buscar o arquivo:

SELECT tablespace_name, file_name 
FROM dba_data_files
 WHERE tablespace_name = 'TBSPACE_USERS_CLIENTES_LOJA1';

6. No WINDOWS SERVER vá na pasta C:\oracle\novoenderecoclientestabelas\, 
clique com botao direito do mouse e na aba 
security pequise o user de servico da oracle: NT SERVICE\OracleServiceORCL, 
que irá encontrar em service do windows.

De permissao de Modify neste diretorio para este user.

Se não der esta permissão, quando tentar trazer o tablespace para online, 
vai dar um erro de falta de permissao:

Error starting at line : 10 in command -
ALTER TABLESPACE tbspace_users_clientes_loja1 ONLINE
Error report -
ORA-01114: IO error writing block to file 19 (block # 1)
ORA-01110: data file 19: 'C:\ORACLE\NOVOENDERECOCLIENTESTABELAS\USERSCLIENTES_LOJA1.DBF'
ORA-27091: unable to queue I/O
ORA-27041: unable to open file
OSD-04002: unable to open file
O/S-Error: (OS 5) Access is denied.
01114. 00000 -  "IO error writing block to file %s (block # %s)"
*Cause:    The device on which the file resides is probably offline. If the
           file is a temporary file, then it is also possible that the device
           has run out of space. This could happen because disk space of
           temporary files is not necessarily allocated at file creation time.
*Action:   Restore access to the device or remove unnecessary files to free
           up space.


7. Traga o tablespace de volta online: Depois de atualizar o dicionário de dados, 
você pode trazer o tablespace de volta online.

ALTER TABLESPACE tbspace_users_clientes_loja1 ONLINE;

SELECT tablespace_name, file_name
 FROM dba_data_files
 WHERE tablespace_name = 'TBSPACE_USERS_CLIENTES_LOJA1';

8. Faça a desconexão do CLIENTE no sql developer e se conecte novamente e veja 
se está tudo certo com as tabelas, view e outros objetos
SELECT * FROM CLIENTE.CUSTOMER;
SELECT * FROM CLIENTE.TBEXEMPLO2;

9. Estando tudo certo, se desejar poderá deletar o tablespace antigo que ficou 
na pasta anterior.
C:\oracle\clientestabelas

-- ----------------------------------------------------------------------------------------------------------------------------------

LAB

Aumentando o datafile de forma manual.

- Vamos ver o tamanho dos nossos DATAFILES   

SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024)   
  AS SIZE_MB FROM DBA_DATA_FILES;

DICA: Se tiver algum problema de visualicao dos dados na tela:
SET LINES 3000
SET PAGES 1000
COLUMN FILE_NAME FORMAT A80

SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024) 
  AS SIZE_MB FROM DBA_DATA_FILES;

- Para vermos o que efetivamente está sendo utilizado dentro dos 
DATAFILES (espacos alocados dentro de files no disco), iremos rodar
o comando abaixo para buscarmos informacoes dos objetos que estáo dentro dos 
segmentos. 
Um tablespace é um container logico e tem segmentos internos, 
que guardam informacoes agrupados sobre tabelas, indices, particoes e etc.

SELECT TABLESPACE_NAME, TO_CHAR(SUM(BYTES)/1024/1024) MB 
  FROM DBA_SEGMENTS GROUP BY TABLESPACE_NAME ORDER BY 1;

- Vamos criar uma tablespace SEM A CLAUSULA DE AUTOEXTEND ON, 
  e vamos ver o que ocorre quando acaba o espaco.

CREATE TABLESPACE TBSPACENOVA DATAFILE 'C:\oracle\tbspacenova.dbf' SIZE 2M;

SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024) 
  AS SIZE_MB FROM DBA_DATA_FILES;

- Agora vamos criar uma tabela dentro desta nova tableSPACE TBSPACENOVA.

create table newtable TABLESPACE TBSPACENOVA 
  AS SELECT * FROM ALL_OBJECTS;

ERRO: ORA-01652: unable to extend temp segment by 128 in tablespace TBSPACENOVA
O oracle chama de segmento temporario (tempo segment) porque a tabela não 
foi fisicamente criada.
Enquanto está sendo criada fica no segmento temporário e no final do processo, 
fica no segmento correto.

- Se alterarmos o tamanho do datafile:

ALTER DATABASE DATAFILE 'C:\oracle\tbspacenova.dbf' RESIZE 40M;

SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024) AS SIZE_MB 
  FROM DBA_DATA_FILES;

- e rodarmos novamente, pode ser que agora o datafile comporte o tamanho da tabela,
  mas se continuarmos a aumentar os dados
  dessa tabela ou de outras neste tablespace e por consequencia neste datafile, 
  seu sistema poderá parar de funcionar devido a
- falta de alocacao de espaco no datafile.

create table newtable TABLESPACE TBSPACENOVA 
   AS SELECT * FROM ALL_OBJECTS;
select count(*) from newtable;

insert into newtable select * from newtable;
insert into newtable select * from newtable;
insert into newtable select * from newtable;
commit;

select count(*) from newtable;  

- Veja no c:\oracle que o arquivo fisico foi aumentado.

- e se rodarmos os dois selects abaixo, vai ver que foi alocado 40M para 
  o datafile e já deve ter sido executado a sua totalidade.
- e no dia a dia, deverá se preocupar e controlar o uso dos datafiles 
  para nao estourar o datafile e assim parar o seu sistema.

SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024) 
  AS SIZE_MB FROM DBA_DATA_FILES;

SELECT TABLESPACE_NAME, TO_CHAR(SUM(BYTES)/1024/1024) MB FROM 
   DBA_SEGMENTS GROUP BY TABLESPACE_NAME ORDER BY 1;


-------------------------------------------------------------------------------------------------------------------


LAB

alter session set container=ORCLPDB;

- Vamos rodar este comando para verificarmos se os tablespaces são permanentes, 
temporários, se sáo bigfiles ou não:

 SELECT TABLESPACE_NAME, CONTENTS, BIGFILE FROM DBA_TABLESPACES;

TABLESPACE_NAME                CONTENTS              BIG
------------------------------ --------------------- ---
SYSTEM                         PERMANENT             NO
SYSAUX                         PERMANENT             NO
UNDOTBS1                       UNDO                  NO
TEMP                           TEMPORARY             NO
USERS                          PERMANENT             NO
TABLESPACE_CLIENTES_LOJA1      PERMANENT             NO
TBSPACE_USERS_CLIENTES_LOJA1   PERMANENT             NO
TBSPACENOVA                    PERMANENT             NO

No Oracle, as tablespaces temporárias e undo são tipos especiais de tablespaces 
usados para finalidades específicas:

Tablespaces Temporárias (Temporary Tablespaces): As tablespaces temporárias são usadas 
para armazenar dados temporários gerados 
durante a execução de consultas SQL que envolvem operações de classificação e junção 
(ordenamento e mesclagem). 
Esses dados temporários podem incluir resultados intermediários de consultas, 
tabelas temporárias, entre outros. 
Esses dados temporários são normalmente descartados quando a sessão do usuário é concluída 
ou quando 
a instrução que os criou é finalizada. As tablespaces temporárias são essenciais para 
otimizar consultas complexas, 
pois permitem que o Oracle execute operações de junção e ordenação sem consumir 
excessivamente 
o espaço nas tablespaces de dados permanentes.

Tablespaces Undo (Undo Tablespaces): As tablespaces undo são usadas para manter 
informações necessárias 
para a operação de rollback (desfazer) das transações. O Oracle mantém um registro 
de todas as alterações 
feitas pelas transações em uma tabela temporária chamada "undo tablespace." 
Se uma transação for revertida (rollback),
 o Oracle usará as informações contidas nesse espaço para reverter as alterações, 
restaurando o estado anterior ao início da transação. 
Isso garante que as transações sejam atomicamente consistentes. Além disso, as informações 
do undo também são usadas 
para suportar recursos como leitura consistente, que permite que as consultas vejam um 
instantâneo consistente 
dos dados no momento em que a consulta foi iniciada, independentemente das alterações 
feitas por outras transações.

--

No Oracle, a distinção entre tablespaces BIGFILE e SMALLFILE está relacionada 
ao tamanho dos arquivos de dados que compõem a tablespace. 

Aqui está como o Oracle faz essa distinção:

Tablespace SMALLFILE: Um tablespace SMALLFILE é composto por um conjunto de arquivos 
de dados individuais, chamados de "datafiles". 
Cada datafile em um tablespace SMALLFILE pode ter um tamanho máximo limitado pela 
arquitetura do sistema operacional 
e pela versão do Oracle Database. Tradicionalmente, os datafiles em tablespaces SMALLFILE 
são limitados a um tamanho máximo 
de 4 GB no Oracle Database 10g e versões anteriores. Em versões mais recentes, como 
o Oracle Database 11g e posteriores, esse limite 
foi aumentado para 32 GB em alguns sistemas operacionais.

Tablespace BIGFILE: Um tablespace BIGFILE, por outro lado, é composto por um único arquivo 
de dados gigante que pode ser 
muito maior do que os datafiles em tablespaces SMALLFILE. O tamanho máximo de um arquivo 
de dados em um tablespace BIGFILE 
é determinado pela arquitetura do sistema operacional e pelo Oracle Database, mas 
geralmente é muito maior 
do que o limite de 4 GB (ou 32 GB em versões mais recentes) dos datafiles SMALLFILE. 
O LIMITE ATUAL MAXIMO É DE 32 TERABYTES.
Isso torna os tablespaces BIGFILE ideais para armazenar grandes volumes de dados em um 
único arquivo, simplificando a administração de tablespaces.

A distinção entre tablespaces BIGFILE e SMALLFILE é importante ao criar tablespaces, 
pois ela afeta o tamanho máximo 
dos arquivos de dados que você pode criar dentro deles. Para criar um tablespace BIGFILE, 
você usa a cláusula BIGFILE ao criar o tablespace:

Vamos rodar:

CREATE BIGFILE TABLESPACE ndbspacebig DATAFILE 'c:\oracle\bigfiletbspace.dbf' SIZE 32G;

O/S-Error: (OS 112) There is not enough space on the disk.

ERRO: SE HOUVE UM ERRO É PORQUE VOCE NAO TEM ESTE ESPACO EM DISCO NO C:\ORACLE DA SUA VM,

*** MAS, apenas como um laboratório vamos criar um tablespace com um file e vamos indicar 
que este file, mesmo menor do que 32G
será do tipo BIGFILE, e neste caso, poderemos no futuro aumentar este tipo de tablespace 
de forma direta, sem precisar adicionar
novos datafiles neste tablespace.

CREATE BIGFILE TABLESPACE ndbspacebig DATAFILE 'c:\oracle\bigfiletbspace.dbf' SIZE 2G;

Tablespace created.

Veja que já foi criado no c:\oracle um novo file com 2GB e se rodarmos este comando 
irá verificar que ele é do tipo BIGFILE:

 SELECT TABLESPACE_NAME, CONTENTS, BIGFILE FROM DBA_TABLESPACES;

TABLESPACE_NAME                CONTENTS              BIG
------------------------------ --------------------- ---
SYSTEM                         PERMANENT             NO
SYSAUX                         PERMANENT             NO
UNDOTBS1                       UNDO                  NO
TEMP                           TEMPORARY             NO
USERS                          PERMANENT             NO
TABLESPACE_CLIENTES_LOJA1      PERMANENT             NO
TBSPACE_USERS_CLIENTES_LOJA1   PERMANENT             NO
TBSPACENOVA                    PERMANENT             NO
NDBSPACEBIG                    PERMANENT             YES

e se rodarmos este comando verá que ele não poderá crescer 
de forma automatica:

 SELECT TABLESPACE_NAME, ROUND(SUM(BYTES)/(1024*1024*1024),2) SUM_GB, 
  ROUND(MAXBYTES/(1024*1024*1024),2) MAX_GB, AUTOEXTENSIBLE 
  FROM DBA_DATA_FILES GROUP BY TABLESPACE_NAME, MAXBYTES,AUTOEXTENSIBLE;

TABLESPACE_NAME                    SUM_GB     MAX_GB AUT
------------------------------ ---------- ---------- ---
SYSTEM                               1.09         32 YES
SYSAUX                                .75         32 YES
UNDOTBS1                              .06         32 YES
USERS                                   0         32 YES
TABLESPACE_CLIENTES_LOJA1              .1        .49 YES
TBSPACE_USERS_CLIENTES_LOJA1          .01        .49 YES
TBSPACENOVA                           .04          0 NO
NDBSPACEBIG                             2          0 NO

------------------------------------------------------------------------------------------------

LAB

Se quisessemos que ele crescesse de forma automática quando o espaço ja tivesse sido 
 todo ocupado, teriamos que criar o 
tablespace desta forma:

CREATE BIGFILE TABLESPACE ndbspacebigcresce DATAFILE 'c:\oracle\bigfiletbspacecresce.dbf' 
  SIZE 2G AUTOEXTEND ON NEXT 10M MAXSIZE 4G;

SELECT TABLESPACE_NAME, ROUND(SUM(BYTES)/(1024*1024*1024),2) SUM_GB, 
  ROUND(MAXBYTES/(1024*1024*1024),2) MAX_GB, AUTOEXTENSIBLE 
  FROM DBA_DATA_FILES GROUP BY TABLESPACE_NAME, MAXBYTES,AUTOEXTENSIBLE;

TABLESPACE_NAME                    SUM_GB     MAX_GB AUT
------------------------------ ---------- ---------- ---
SYSTEM                               1.09         32 YES
SYSAUX                                .75         32 YES
UNDOTBS1                              .06         32 YES
USERS                                   0         32 YES
TABLESPACE_CLIENTES_LOJA1              .1        .49 YES
TBSPACE_USERS_CLIENTES_LOJA1          .01        .49 YES
TBSPACENOVA                           .04          0 NO
NDBSPACEBIG                             2          0 NO
NDBSPACEBIGCRESCE                       2          4 YES

DICA :
Se você ativou o recurso de extensão automática, não será necessário aumentar o tamanho do 
espaço de tabela, 
independentemente do tipo do tablespace (big ou smallfile). Nesse caso, o tablespace é 
redimensionado automaticamente 
conforme necessário. 

se você não ativou o recurso de extensão automática 
e deseja redimensionar o tablespace, faça o seguinte:

Para tablespaces do tipo BIGFILE: 

redimensione o TABLESPACE usando o comando ALTER TABLESPACE. 
Você pode especificar o tamanho em quilobytes (K), megabytes (M), gigabytes (G)
ou terabytes (T). 
O TABLESPACE do tipo bigfile possui um único arquivo de dados e este comando redimensiona 
o arquivo de dados(datafile) único subjacente associado ao tablespace.

O NDBSPACEBIG está com 2G, LEMBRA?

SELECT TABLESPACE_NAME, ROUND(SUM(BYTES)/(1024*1024*1024),2) SUM_GB, 
  ROUND(MAXBYTES/(1024*1024*1024),2) MAX_GB, AUTOEXTENSIBLE 
  FROM DBA_DATA_FILES GROUP BY TABLESPACE_NAME, MAXBYTES,AUTOEXTENSIBLE;

Vamos aumentar para 3GB:

ALTER TABLESPACE NDBSPACEBIG  RESIZE 3G;            

Veja no disco em c:\oracle e rode novamente:

SELECT TABLESPACE_NAME, ROUND(SUM(BYTES)/(1024*1024*1024),2) SUM_GB, 
  ROUND(MAXBYTES/(1024*1024*1024),2) MAX_GB, AUTOEXTENSIBLE 
  FROM DBA_DATA_FILES GROUP BY TABLESPACE_NAME, MAXBYTES,AUTOEXTENSIBLE;
     
E se quisermos diminuir o tamanho do tablespace e do datafile no disco para 500M 
para liberar espaço no disco?

ALTER TABLESPACE NDBSPACEBIG  RESIZE 500M; 

SELECT TABLESPACE_NAME, ROUND(SUM(BYTES)/(1024*1024*1024),2) SUM_GB,
  ROUND(MAXBYTES/(1024*1024*1024),2) MAX_GB, AUTOEXTENSIBLE 
  FROM DBA_DATA_FILES GROUP BY TABLESPACE_NAME, MAXBYTES,AUTOEXTENSIBLE;
   
obs: Vc conseguiu fazer esta operação de forma simples, porque não tinha objetos 
como tabelas, indices que são os objetos que mais ocupam espaço nos tablespaces/datafiles,
que já ocupavam mais de 500M, senão iria receber uma mensagem de erro 

--------------------------------------------------------------------------------------

LAB

E se quisermos aumentar OU diminuir um tablespace que foi criado com padrão 
smallfile, neste exemplo: TABLESPACE_CLIENTES_LOJA1 

Este tablespace/datafile está no diretorio C:\oracle\clientestabelas e tem 102 MB.

SELECT TABLESPACE_NAME, ROUND(SUM(BYTES)/(1024*1024*1024),2) SUM_GB, 
  ROUND(MAXBYTES/(1024*1024*1024),2) MAX_GB, AUTOEXTENSIBLE 
  FROM DBA_DATA_FILES GROUP BY TABLESPACE_NAME, MAXBYTES,AUTOEXTENSIBLE;

Se quisermos aumentar para 1GB.

ALTER TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1 RESIZE 1G;  

ORA-32773: operation not supported for smallfile tablespace

E SE QUISERMOS AUMENTAR PARA 103M  ??

ALTER TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1 RESIZE 103M; 
ORA-32773: operation not supported for smallfile tablespace

ATENCAO: Para aumentarmos um tablespace que foi criado de forma padrão, ou seja, 
sem uma indicação 
que ele seria do tipo BIGFILE, não conseguimos
de forma simples aumentar o tablespace como foi no caso que fizemos para tablespace 
do tipo bigfile.

Neste caso, teremos que adicionar um novo datafile no disco e acrescentar no tablespace 
existente. Poderá criar no mesmo disco ou em outro disco e
as vezes está estratégia é interessante para diminuir a contenção no acesso ao disco, 
no mesmo datafile, ou seja, separa-se os tablespaces e datafiles
em discos diferentes. Poderia ainda criar um novo tablespace do tipo smallfile maior, 
mover todos os objetos para ele e deletar o tablespace anterior
ou ainda, poderia criar um novo tablespace do tipo bigfile com tamamho maior, mover todos 
os objetos para este e deletar o anterior.
O ideal, se já imagina que seus datafiles poderão ser grandes é já criar com este tipo.

E SE QUISERMOS APENAS DIMINUIR O TAMANHO DO DATAFILE?

ALTER TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1 RESIZE 100M;
ORA-32773: operation not supported for smallfile tablespace

Teriamos o mesmo problema. Neste caso, teriamos que criar um novo tablespace e mover todos
 os objetos para este novo tablespace e depois
deletar o tablespace anterior.

--

Vamos entao a um exemplo de adicionar um novo datafile ao tablespace 
TBSPACE_USERS_CLIENTES_LOJA1 RESIZE com mais 300M.

ALTER TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1 
  ADD DATAFILE 'C:\oracle\clientestabelas\new_TBSCLIENTES_LOJA1.dbf' SIZE 300M;

Tablespace altered.

Veja que no C:\oracle\clientestabelas\ foi criado um novo arquivo com 300Mbytes.

 SELECT TABLESPACE_NAME, CONTENTS, BIGFILE FROM DBA_TABLESPACES;

SELECT TABLESPACE_NAME, ROUND(SUM(BYTES)/(1024*1024*1024),2) SUM_GB, 
  ROUND(MAXBYTES/(1024*1024*1024),2) MAX_GB, AUTOEXTENSIBLE 
FROM DBA_DATA_FILES GROUP BY TABLESPACE_NAME, MAXBYTES,AUTOEXTENSIBLE;

E VAMOS VER SOBRE OS ESPACOS JÁ USADOS:

SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024) AS SIZE_MB 
  FROM DBA_DATA_FILES;

SELECT TABLESPACE_NAME, TO_CHAR(SUM(BYTES)/1024/1024) MB 
  FROM DBA_SEGMENTS GROUP BY TABLESPACE_NAME ORDER BY 1;

- SE O VISUAL NAO FICOU LEGAL, LEMBRE DE RODAR NO SQLPLUS:
SET LINES 3000
SET PAGES 1000
COLUMN FILE_NAME FORMAT A80

E RODE NOVAMENTE:

SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024) AS SIZE_MB 
  FROM DBA_DATA_FILES;

TABLESPACE_NAME                FILE_NAME                                                                        SIZE_MB
------------------------------ -------------------------------------------------------------------------------- ----------------------------------------
SYSTEM                         C:\APP\ADMINISTRATOR\ORADATA\ORCL\SYSTEM01.DBF                                   1120
SYSAUX                         C:\APP\ADMINISTRATOR\ORADATA\ORCL\SYSAUX01.DBF                                   770
UNDOTBS1                       C:\APP\ADMINISTRATOR\ORADATA\ORCL\UNDOTBS01.DBF                                  60
USERS                          C:\APP\ADMINISTRATOR\ORADATA\ORCL\USERS01.DBF                                    5
--> TABLESPACE_CLIENTES_LOJA1  C:\ORACLE\CLIENTESTABELAS\TBSCLIENTES_LOJA1.DBF                                  100
--> TABLESPACE_CLIENTES_LOJA1  C:\ORACLE\CLIENTESTABELAS\NEW_TBSCLIENTES_LOJA1.DBF                              300
TBSPACE_USERS_CLIENTES_LOJA1   C:\ORACLE\NOVOENDERECOCLIENTESTABELAS\USERSCLIENTES_LOJA1.DBF                    15
TBSPACENOVA                    C:\ORACLE\TBSPACENOVA.DBF                                                        40
NDBSPACEBIG                    C:\ORACLE\BIGFILETBSPACE.DBF                                                     500
NDBSPACEBIGCRESCE              C:\ORACLE\BIGFILETBSPACECRESCE.DBF                                               2048

Está alocado 400MB para o tablespace TABLESPACE_CLIENTES_LOJA1

Poderia ainda adicionar mais datafiles no tablespace, sem colocar um limite maximo
mas com opcao de autoextensao:

ALTER TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1  
  ADD DATAFILE 'C:\oracle\clientestabelas\new2_TBSCLIENTES_LOJA1.dbf' 
  SIZE 600M AUTOEXTEND ON;

SELECT TABLESPACE_NAME, ROUND(SUM(BYTES)/(1024*1024*1024),2) SUM_GB, 
  ROUND(MAXBYTES/(1024*1024*1024),2) MAX_GB, AUTOEXTENSIBLE 
  FROM DBA_DATA_FILES GROUP BY TABLESPACE_NAME, MAXBYTES,AUTOEXTENSIBLE;

TABLESPACE_NAME                    SUM_GB     MAX_GB AUT
------------------------------ ---------- ---------- ---
SYSTEM                               1.09         32 YES
SYSAUX                                .75         32 YES
UNDOTBS1                              .06         32 YES
USERS                                   0         32 YES
TABLESPACE_CLIENTES_LOJA1              .1        .49 YES
TABLESPACE_CLIENTES_LOJA1             .29          0 NO
--) TABLESPACE_CLIENTES_LOJA1         .59         32 YES
TBSPACE_USERS_CLIENTES_LOJA1          .01        .49 YES
TBSPACENOVA                           .04          0 NO
NDBSPACEBIG                           .49          0 NO
NDBSPACEBIGCRESCE                       2          4 YES

E assim, mesmo que os outros datafiles crescessem e chegassem ao limite, 
ainda existiria outro datafile para o tablespace
com sem limite de 32GB pois criamos sem indicar que seria bifile e assim foi 
criado com limite de 32GB.

DICA:
Quando você define AUTOEXTEND ON em um datafile no Oracle sem especificar um limite 
máximo (MAXSIZE), o datafile pode crescer 
indefinidamente até que o espaço disponível no disco seja totalmente consumido
ou limite do tipo de file. 
Isso significa que o datafile continuará 
a crescer automaticamente sempre que o espaço alocado para ele estiver prestes a ser 
totalmente utilizado.

Embora isso seja conveniente para garantir que o datafile não fique sem espaço para 
acomodar dados adicionais, 
é importante monitorar o crescimento do datafile e o espaço disponível 
no disco para evitar problemas de falta de espaço no sistema de arquivos.

Certifique-se de ter um sistema de monitoramento adequado em vigor para controlar 
o crescimento dos datafiles 
e considerar a configuração de limites máximos (usando MAXSIZE) se desejar impor limites 
estritos ao tamanho 
dos datafiles para evitar que consumam todo o espaço em disco disponível.


------------------------------------------------------------------------------------------

LAB 

alter session set container=ORCLPDB;

Liberando espaco no disco com um tablespace smallfile

O oracle, independentemente se for tablespace do tipo bigfile ou smallfile, 
como já tinha alocado espaco nos datafiles
mesmo deletando uma tabela, com drop table , delete, truncate table, o oracle apenas 
marca aquele segmento como
livre para ser usado novamente, mas nao diminui o espaco fisico, porque isto seria 
custoso em termos de I/o.

Se realmente quiser reduzir o tamanho do tablespace, devido alguma urgencia de falta de 
espaco do disco que poderá ocorrer rapidamente, 
crie um novo tablespace com o espaço desejado no mesmo disco, se ainda existir espaco 
ou em outro disco, mova todos os seus dados manualmente para o novo tablespace menor 
agora e depois delete o antigo tablespace/datafile.

Vamos fazer esta simulacao. Rode o comando abaixo, e veja que será criado um novo 
tablespace e datafile, iniciando com 10M no folder c:\oracle

CREATE TABLESPACE TBSPACENEW  DATAFILE 'C:\oracle\TBSPACENEW.dbf' 
 SIZE 10M AUTOEXTEND ON NEXT 50M MAXSIZE UNLIMITED;

SET LINES 3000
SET PAGES 1000
COLUMN FILE_NAME FORMAT A80

SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024) AS SIZE_MB
 FROM DBA_DATA_FILES;

---

AGORA, O QUE TEREMOS QUE FAZER É MOVER AS TABELAS QUE ESTAVAM NO ANTIGO 
TABLESPACE / DATAFILE PARA O NOVO COM 10M.
*** DEPOIS DE MOVER AS TABELAS REALIZAR UM REBUILD DOS INDEX, 
MAS ESTA QUESTÃO VEREMOS NO MÓDULO SOBRE PERFORMANCE DO ORACLE.

Vamos ver quais tabelas existem dentro do tablespace que queremos deletar para liberar 
espaco- Teremos
que mover estas tabelas para o novo tablespace menor.

SELECT TABLE_NAME FROM DBA_TABLES WHERE TABLESPACE_NAME = 'TBSPACENOVA';

SELECT t.TABLE_NAME, t.TABLESPACE_NAME, u.USERNAME AS OWNER 
 FROM DBA_TABLES t JOIN DBA_USERS u ON t.OWNER = u.USERNAME 
 WHERE t.TABLESPACE_NAME = 'TBSPACENOVA';

TABLE_NAME                                                                                                                               TABLESPACE_NAME                OWNER
-------------------------------------------------------------------------------------------------------------------------------- ------------------------------ --------------------------------------------------------------------------------------------------------------------------------
NEWTABLE                                                                                                                                 TBSPACENOVA                    SYS

Existe apenas a tabela que criamos NEWTABLE como user SYS, e colocamos na tablespace 
TBSPACENOVA. Se houvesse outras tabelas teria que move-las para 
o novo tablespace TBSPACENEW, conforme comando abaixo:                                                                                                                                        

ALTER TABLE NEWTABLE MOVE TABLESPACE TBSPACE_USERS_CLIENTES_LOJA1;

SELECT t.TABLE_NAME, t.TABLESPACE_NAME, u.USERNAME AS OWNER 
  FROM DBA_TABLES t JOIN DBA_USERS u ON t.OWNER = u.USERNAME 
  WHERE t.TABLESPACE_NAME = 'TBSPACE_USERS_CLIENTES_LOJA1';

Agora ja pode rodar um comando para deletar o tablespace antigo e deletar fisicamente 
o datafile, liberado o espaco no disco.

DROP TABLESPACE TBSPACENOVA INCLUDING CONTENTS AND DATAFILES;

RODE:

SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024) AS SIZE_MB 
 FROM DBA_DATA_FILES;
                                                      
OBS:

Isso efetivamente remove o tablespace TBSPACENOVA e todos os seus conteúdos, 
incluindo tabelas, índices, objetos e os datafiles associados.

A cláusula INCLUDING CONTENTS especifica que todos os objetos dentro do tablespace, 
como tabelas e índices, devem ser excluídos.

A cláusula AND DATAFILES especifica que os datafiles físicos associados ao tablespace 
também devem ser excluídos do sistema de arquivos. 
Isso significa que o espaço ocupado pelos datafiles no sistema de arquivos 
será liberado do dicionário de dados do Oracle e no disco.

Tenha muito cuidado ao usar esse comando, pois ele é irreversível e pode causar a 
perda permanente de dados. Certifique-se de fazer backups adequados e estar 
absolutamente certo de que deseja excluir o tablespace e seus dados antes de 
executar esse comando. Além disso, você deve ter privilégios de a
dministrador do banco de dados ou privilégios adequados para executar essa operação.

------------------------------------------------------------------------------------------


TABLESPACE TEMPORÁRIOS

LAB

SET LINES 3000
SET PAGES 1000
COLUMN FILE_NAME FORMAT A80

o que sao temporary tablespaces?

Temporary tablespaces, ou tablespaces temporários em português, 
são tablespaces especiais no Oracle Database projetados para armazenar 
temporariamente dados que são gerados como parte das operações internas do banco de dados.
Esses tablespaces são usados principalmente 
para armazenar dados temporários, como resultados intermediários de consultas, 
classificações, joins, agrupamentos 
e outras operações temporárias. Eles são essenciais para melhorar o desempenho e a 
eficiência das consultas e operações de banco de dados.

Para quem trabalha com o SQL SERVER é a TEMPDB que fica em arquivos no disco e o 
SQL SERVER se tem memória fisica suficiente realiza sempre
que possivel, operacoes envolvendo a TEMPDB na RAM. No Oracle não é diferente. 
Por exemplo, quando o Oracle tentar por exemplo ordenar
um resultado de uma grande consulta (ordey by) e não tiver memória fisica disponivel 
naquele momento para realizar esta operacao, 
ele irá utilizar os files de TEMP no disco para realizar esta operação, o que já sabe, 
que será feita de uma forma dezenas e até mesmo
centenas de vezes mais lenta do que se tivesse memória RAM disponivel, mas ele precisa 
fazer esta operação e ai que entra as tablespace temporárias.
Quanto mais memória RAM tiver disponivel, mais rápido será o banco de dados e os sistemas 
que o acessam. Neste caso, tente colocar os temp files
e um disco SSD de alta velocidade.

A Oracle oferece algumas recomendações gerais sobre o dimensionamento e a configuração 
de temporary tablespaces e seus tempfiles. 
No entanto, as melhores práticas específicas podem variar dependendo da carga de trabalho 
e dos requisitos do seu banco de dados. 

Aqui estão algumas diretrizes gerais:

Número de Tempfiles: A Oracle recomenda que você crie vários tempfiles em vez de depender 
de um único tempfile grande. 
Isso ajuda a melhorar a concorrência e o desempenho. O número de tempfiles pode variar, 
mas geralmente é aconselhável 
ter pelo menos o mesmo número de tempfiles que você tem CPUs disponíveis no servidor 
quando for trabalhar com um grupo de temp tablespaces, 
que iremos ver a frente.
Mas ainda, por exemplo, poderá dividir a carga das operacoes de I/O, colocando 
users/schemas ou grandes tabelas/indices em temp tablespace especificos.

Tamanho dos Tempfiles: O tamanho dos tempfiles pode variar de acordo com a carga de 
trabalho do banco de dados. 
Em muitos casos, os tempfiles podem ter entre 1 GB e 10 GB. O importante é dimensionar 
os tempfiles de acordo 
com a carga de trabalho para evitar a expansão automática frequente.

Espaço de Armazenamento: Certifique-se de que haja espaço suficiente disponível no 
sistema de arquivos para 
acomodar o tamanho dos tempfiles e seu crescimento. O espaço de armazenamento deve ser 
dimensionado de acordo com as necessidades do banco de dados.

Local dos Tempfiles: É importante que o local de armazenamento tenha um ótimo desempenho 
de E/S, pois as operações de
ordenação e junção temporárias podem ser intensivas em I/O, e preferencialmente em um 
disco separado dos tablespaces de dados,
para minimizar a contenção.

AUTOEXTEND: É comum configurar os tempfiles com a opção AUTOEXTEND ativada para que eles 
possam crescer automaticamente 
quando necessário. No entanto, você deve monitorar o uso do espaço e o crescimento dos 
tempfiles para garantir que o sistema de arquivos não fique sem espaço.

Locais Múltiplos: Se você estiver usando tablespaces temporárias separadas para 
diferentes cargas de trabalho 
ou para separar tarefas, pode ser útil configurar tempfiles em locais de armazenamento 
diferentes para otimizar a E/S.

Lembrando que essas são recomendações gerais e que você deve ajustar o dimensionamento 
e a configuração dos 
tempfiles de acordo com as necessidades específicas do seu ambiente e carga de trabalho. 
É importante monitorar regularmente o espaço e o desempenho do seu sistema para garantir 
que as configurações estejam adequadas.

Proporção Baseada em Uso: Em alguns ambientes, uma proporção comum é alocar 
aproximadamente 20-30% do espaço total do banco de dados para o TEMP tablespace. 
No entanto, isso pode variar significativamente dependendo dos padrões de acesso aos 
dados e das consultas executadas.

Para verificar as temporary tablespaces em seu banco de dados Oracle e seus datafiles 
associados, 
você pode consultar a visualização DBA_TEMP_FILES. Aqui está um exemplo de consulta:

SELECT tablespace_name, file_name, bytes/1024/1024 as MB, status FROM dba_temp_files;

TABLESPACE_NAME                FILE_NAME					MB  	STATUS
------------------------------ --------------------------------------------------------------------------------
TEMP                           C:\APP\ADMINISTRATOR\ORADATA\ORCL\TEMP01.DBF    20	ONLINE

*** Aqui temos apenas 1 file para TEMP, no mesmo disco das tablespace de dados 
    e com apenas 20MB. 
    Em um ambiente de produção, deverá mudar este padrão, conforme recomendação da Oracle.

DICA:
 "ONLINE" indica que o tempfile está atualmente ativo e pode ser usado para armazenar 
dados temporários 
pelo Oracle Database. Quando um tempfile está "ONLINE", ele está pronto para receber 
dados temporários 
gerados durante operações de classificação, junção e outras atividades que requerem 
armazenamento temporário. 
Isso é uma parte normal do funcionamento do banco de dados Oracle.

Um tempfile de uma temporary tablespace no Oracle pode ficar "OFFLINE" por várias razões, 
principalmente devido 
a problemas de disponibilidade ou administração. 

Aqui estão algumas razões pelas quais um tempfile pode ficar "OFFLINE":

- Falha no Sistema de Arquivos: Se o sistema de arquivos no qual o tempfile está 
  armazenado falhar 
  ou ficar inacessível, o tempfile pode ficar offline.

- Erro de E/S: Erros de E/S, como leituras ou gravações corrompidas ou falhas na unidade 
  de disco, 
  podem causar a indisponibilidade do tempfile e colocá-lo offline.

- Ações Manuais: Um administrador de banco de dados pode colocar manualmente um tempfile 
  offline 
  por motivos de movimentacao da TEMP para outro disco.

- Espaço Insuficiente: Se o disco ou o sistema de arquivos onde o tempfile está localizado 
  ficar sem espaço, o tempfile pode ser colocado offline.

- Problemas de Configuração: Problemas na configuração da temporary tablespace, 
  como restrições 
  de quota ou tamanho insuficiente de tempfiles, podem levar ao status offline.

- Desligamento Controlado: Durante um desligamento controlado do banco de dados, 
  os tempfiles 
  podem ser colocados offline antes do desligamento completo.

- Bloqueio: Se o tempfile estiver bloqueado por alguma operação ou sessão, ele pode 
  ser colocado offline temporariamente 
  até que o bloqueio seja resolvido.

SIMULAÇÃO:

- Vamos aumentar a temporaria tablespace de 35M para 50M:

ALTER DATABASE TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP01.DBF' RESIZE 50M;
SELECT tablespace_name, file_name, bytes/1024/1024 as MB, status FROM dba_temp_files;

- Vamos agora criar mais uma temporaria tablespace:
Procure manter o tamanho das TEMFILES iguais.

CREATE TEMPORARY TABLESPACE TEMP4
  TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP04.DBF' SIZE 50M;

- Como alterar para autoextend as duas files??

ALTER DATABASE TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP01.DBF' 
  AUTOEXTEND ON NEXT 70M MAXSIZE 100M;
ALTER DATABASE TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP04.DBF' 
  AUTOEXTEND ON NEXT 50M MAXSIZE 100M;

SELECT tablespace_name, file_name, bytes/1024/1024 as MB, MAXBYTES/1024/1024 as MAXMB, status FROM dba_temp_files;

- e se quiser alterar de forma ilimitada até o tamanho do disco?

ALTER DATABASE TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP01.DBF' AUTOEXTEND ON NEXT 50M MAXSIZE unlimited;
ALTER DATABASE TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP04.DBF' AUTOEXTEND ON NEXT 50M MAXSIZE unlimited;

- Vamos rodar O comando ABAIXO para ver qual o TEMP tablespace está configurada 
  como padrao do Oracle, 
  ou seja, qual será usado pelos users e tabelas caso nao 
  venhamos a definir um tablespace temporário especifico. 

  Diferente do sql server por exemplo, que tem os files da TEMPDB que servem
  para todas as ope1racoes temporarias da instancia sql e que estes arquivos sao 
  compartilhados por todos os bancos de dados e users
  da instancia (instalacao) sql server em um servidor fisico ou virtual, no ORACLE, 
  voce pode ter 
  TEMPORARIOS TABLESPACE PARA CADA USER/SCHEMA e assim
  pode por exemplo em uma mesma instalacao ORACLE, que tenham varios SCHEMAS, 
  colocar as temporarias tablespaces para 
  um SCHEMA CRITICO EM UM DISCO
  SEPARADO SUPER RAPIDO E ASSIM EVITARÁ A CONCORRENCIA DE ACESSO AO DISCO 
  POR OUTROS SCHEMAS NAO TAO CRITICOS.

SELECT * 
  FROM DATABASE_PROPERTIES WHERE PROPERTY_NAME LIKE '%TABLESPACE%';

- AQUI TRAZ A INFORMACAO QUE O PERMANENTE TABLESPACE DEFAULT É O USERS, OU SEJA, 
  QUALQUER USER/SCHEMA, TABELA, ... QUE SEJA CRIADO
  SEM QUE SEJA INDICADO UM TABLESPACE SERÁ CRIADO NA TABLESPACE USERS, 
  MAS ISTO JÁ VIMOS E NÃO É O TEMA DESTE LABORATÓRIO.

DEFAULT_PERMANENT_TABLESPACE
USERS
Name of default permanent tablespace

- AQUI SIM, TRAZ A INFORMAÇÀO QUE ESTAMOS TRABALHANDO. A TEMPORARY TABLESPACE É A TEMP, 
  ENTÃO TODAS AS OPERACOES SQL QUE PRECISAM ORDENAR, 
  GROUP BY, JOIN, SELECT INTO, criacao de tabelas temporaria, E OUTRAS SERAO EXECUTADAS 
  NESTA TEMP, NO DISCO, CASO NÃO SEJA POSSIVEL EXECUTAR EM MEMORIA FISICA.

DEFAULT_TEMP_TABLESPACE
TEMP
Name of default temporary tablespace

PARA INDICARMOS OUTRA TEMP QUE DEVERIA SER A DEFAULT PARA TODOS OS SCHEMAS, QUE PODERIA 
ESTAR EM OUTRO DISCO MAIS RAPIDO, 
OU MESMO PODERIAMOS DEFINIR TEMP PARA USER/SCHEMAS ESPECIFICOS, 
PODEMOS FAZER DA SEGUINTE FORMA:

PARA TODOS OS SCHEMAS: 

ALTER DATABASE DEFAULT TEMPORARY TABLESPACE TEMP4;

SELECT * FROM DATABASE_PROPERTIES WHERE PROPERTY_NAME LIKE '%TABLESPACE%';
SELECT username, temporary_tablespace FROM dba_users;

PARA USERS/SCHEMAS ESPECIFICOS:

Para reforçar, aqui estão alguns pontos importantes a serem considerados:

Usuários e Tablespace Temporário Padrão: Cada usuário no Oracle pode ter uma tablespace 
temporária padrão atribuída a ele. 
Isso significa que, quando um usuário cria uma tabela temporária ou executa uma consulta 
que gera dados temporários, 
esses dados serão armazenados na tablespace temporária padrão desse usuário, 
a menos que explicitamente especificado de outra forma.

Efeito na Alocação de Espaço: Ter uma tablespace temporária padrão não impede que um 
usuário utilize 
outras tablespaces temporárias. Os usuários ainda podem criar tabelas temporárias 
em outras tablespaces temporárias, 
se assim o desejarem. No entanto, a tablespace temporária padrão é usada quando o usuário 
não especifica explicitamente 
uma tablespace temporária ao criar tabelas temporárias ou realizar operações temporárias.

- Definindo um novo Tablespace Temporária Padrão para um user/schema ESPECIFICO: 
  Para definir a tablespace temporária padrão de um usuário, você pode usar o seguinte 
  comando:

-- vamos ver o atual tablespace temporario do user/SCHEMA CLIENTE
SELECT username, temporary_tablespace FROM dba_users WHERE username = 'CLIENTE';

- Vamos criar um novo

CREATE TEMPORARY TABLESPACE TEMP5
  TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP05.DBF' SIZE 50M;

ALTER USER CLIENTE TEMPORARY TABLESPACE TEMP5;
SELECT username, temporary_tablespace FROM dba_users WHERE username = 'CLIENTE';

- SE MANTEM COMO DEFAULT TEMP2 PARA OS NOVOS USERS E OBJETOS A SEREM CRIADOS, 
  CASO NAO SEJA DEFINIDO TEMPS ESPECIFICOS:

SELECT * FROM DATABASE_PROPERTIES WHERE PROPERTY_NAME LIKE '%TABLESPACE%';

SELECT username, temporary_tablespace FROM dba_users;

Ter uma tablespace temporária padrão é uma maneira conveniente de garantir que cada 
usuário/schema tenha um local adequado 
para armazenar dados temporários sem a necessidade de especificar a tablespace temporária 
em cada consulta. 
No entanto, os usuários ainda têm a flexibilidade de usar outras tablespaces temporárias, 
se necessário, para ganhos de performance por exemplo,
para USER/SCHEMAS OU OPERACOES SQL EM OBJETOS ESPECIFICOS E CRITICOS.

---------------------------------------------------------------------------------------------------------

GRUPOS DE TABLESPACE TEMPORARIOS

Os grupos de tablespaces temporárias (temporary tablespace groups) são uma funcionalidade 
do Oracle que permite 
criar conjuntos de tablespaces temporárias para otimizar o gerenciamento de espaço 
temporário no banco de dados. 
Eles são especialmente úteis em ambientes onde há vários usuários e sessões concorrentes 
que executam operações que exigem armazenamento temporário, como ordenações e junções.

Aqui está uma visão geral dos grupos de tablespaces temporárias e suas vantagens:

Agrupamento de Tablespaces Temporárias: Um grupo de tablespaces temporárias é uma coleção 
de tablespaces temporárias. 
Isso permite que você agrupe várias tablespaces temporárias em um único grupo.

Melhor Utilização de Recursos: Com um grupo de tablespaces temporárias, o Oracle pode 
distribuir automaticamente 
as operações temporárias entre as tablespaces no grupo. Isso ajuda a evitar a sobrecarga 
de uma única tablespace temporária e, 
assim, melhora a utilização dos recursos do banco de dados.

Por exemplo, quando houver um grande order by, poderá ser executado de forma automático 
a ordenaçào em vários temp tablespaces, até mesmo
em discos diferentes, se não houver memória fisica disponivel naquele momento.

Balanceamento de Carga: Os grupos de tablespaces temporárias permitem um melhor 
balanceamento de carga, pois as operações temporárias 
são distribuídas de forma mais uniforme entre as tablespaces no grupo. 
Isso pode melhorar o desempenho em ambientes de banco de dados de alto tráfego. 
Tente como ponto de partida, criar temp tablespace de acordo com mumero de cpus
do servidor, limitado iniciamente entre 4 a 9 temp tablespace dentro do grupo 
e com o mesmo tamanho dos files.

Maior Disponibilidade: Se uma tablespace temporária no grupo estiver offline ou não 
estiver disponível por qualquer motivo, 
o Oracle pode continuar a usar outras tablespaces temporárias no grupo, 
minimizando a interrupção das operações temporárias.

Facilidade de Gerenciamento: O gerenciamento de tablespaces temporárias é simplificado 
com o uso de grupos. 
Você pode adicionar ou remover tablespaces temporárias de um grupo conforme necessário, 
facilitando a adaptação às demandas do sistema.

Controle de Consumo de Espaço: É possível configurar limites de espaço para tablespaces 
individuais dentro de um grupo de 
tablespaces temporárias. Isso ajuda a controlar o consumo de espaço temporário 
e evita que uma única tablespace consuma todo o espaço disponível.

Configuração Flexível: Você pode configurar grupos de tablespaces temporárias com base 
em suas necessidades específicas. 
Isso significa que você pode criar grupos que atendam a diferentes tipos de operações 
temporárias ou grupos dedicados 
a usuários ou aplicativos específicos.

* O grupo contém um ou mais tablespace temporários e contém apenas tablespace temporário.
Não é criado explicitamente. Ele é criado implicitamente quando o primeiro tablespace 
temporário é atribuído 
a ele e é excluído quando o último tablespace temporário é removido do grupo.

Em resumo, os grupos de tablespaces temporárias são uma maneira eficaz de otimizar 
o uso do espaço temporário no Oracle, 
melhorar o desempenho e facilitar o gerenciamento em ambientes de banco de dados complexos. 
Eles permitem que você tire proveito do paralelismo e da distribuição de carga para 
operações temporárias, 
contribuindo para um ambiente de banco de dados mais eficiente e equilibrado.

LAB

alter session set container=ORCLPDB;

Vamos verificar se existe algum grupo já criado:

select tablespace_name, group_name from DBA_TABLESPACE_GROUPS;

-- Crie o grupo de tablespaces temporárias

 CREATE TEMPORARY TABLESPACE temp10Cliente
     TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP10.DBF'  SIZE 100M
     TABLESPACE GROUP tempgroupCLIENTE;

select tablespace_name, group_name from DBA_TABLESPACE_GROUPS;

-- Para adicionar um outro temporario tablespace a um grupo de tablespace temporario. 
Podemos criar um novo
tablespace temporario e já adicionar:

 CREATE TEMPORARY TABLESPACE temp11Cliente
     TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP11.DBF'  SIZE 100M
     TABLESPACE GROUP tempgroupCLIENTE;

select tablespace_name, group_name from DBA_TABLESPACE_GROUPS;

ou podemos pesquisar os temporary tablespace já existente e depois adicionar:

SELECT tablespace_name, file_name FROM dba_temp_files;

ALTER TABLESPACE TEMP4 TABLESPACE GROUP tempgroupCLIENTE;

select tablespace_name, group_name from DBA_TABLESPACE_GROUPS;

e agora como podemos configurar para que um user/schema CLIENTE 
use este grupo de tableSPACE temporario?

-- PARA VER TODOS OS TABLESPACE TEMPORARIOS
SELECT tablespace_name, contents, status FROM dba_tablespaces;

-- PARA VER OS USERS E QUAIS TABLESPACE TEMPORARIOS 
SELECT u.username, ts.tablespace_name FROM dba_users u 
  LEFT JOIN dba_temp_files ts ON u.temporary_tablespace = ts.tablespace_name;  

-- PODERA AGORA COLOCAR UM USER/SCHEMA ESPECIFICO CRIADO COMO O USER/SCHEMA CLIENTE
   NO GRUPO DO TABLESPACE TEMPORARIO, PARA ESTE USER/SCHEMA USAR ESTE GRUPO 
  AGORA AO INVES DE UM UNICO TABLESPACE, CONFORME ABAIXO:

  ALTER USER CLIENTE TEMPORARY TABLESPACE TEMPGROUPCLIENTE;

  SELECT username, temporary_tablespace FROM dba_users WHERE username = 'CLIENTE';

-- OU PODEREMOS DEFINIR QUE AGORA ESTE GRUPO DE TABLESPACE TEMPORARIOS, 
   COMPOSTO DE 3 TABLESPACE SERÁ USADO AGORA COMO UM PADRAO PARA 
   TODOS OS FUTUROS USERS/SCHEMAS OU TABELAS A SEREM CRIADAS:

select tablespace_name, group_name from DBA_TABLESPACE_GROUPS;

SELECT * FROM DATABASE_PROPERTIES WHERE PROPERTY_NAME LIKE '%TABLESPACE%';

DEFAULT_TEMP_TABLESPACE
TEMP2
Name of default temporary tablespace

ALTER DATABASE DEFAULT TEMPORARY TABLESPACE TEMPGROUPCLIENTE;
SELECT * FROM DATABASE_PROPERTIES WHERE PROPERTY_NAME LIKE '%TABLESPACE%';

DEFAULT_TEMP_TABLESPACE
TEMPGROUPCLIENTE
Name of default temporary tablespace

---------------------------------------------------------------------------------------------------------

SE QUISERMOS REDUZIR O TAMANHO DAS TEMP FILES?

LAB

ALTER DATABASE TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP10.DBF' RESIZE 30M;
ALTER DATABASE TEMPFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP11.DBF' RESIZE 30M;

SELECT tablespace_name, file_name, bytes/1024/1024 as MB, MAXBYTES/1024/1024 as MAXMB, 
 status FROM dba_temp_files;

-----------------------------------------------------------------------------------------------------------

SE QUISER EXCLUIR UM TEMP TABLESPACE DE UM GRUPO

LAB

Isto pode ocorrer por exemplo, quando não temos mais espacos no disco  para aumentar os 
files do temporary tablespace
e queremos colocar em outro disco, de forma ONLINE, ou seja, sem parar o ORACLE.

SET LINES 3000
SET PAGES 1000
COLUMN FILE_NAME FORMAT A80

- Podemos pesquisar os temporary tablespace já existente:

SELECT tablespace_name, file_name, status FROM dba_temp_files;
select tablespace_name, group_name from DBA_TABLESPACE_GROUPS;

- Colocamos o arquivo temporário TEMP4 que está em uso como off-line 
  para descarte posterior.

Alter database tempfile 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP04.DBF' offline;

SELECT tablespace_name, file_name, status FROM dba_temp_files;

- Aqui eliminamos o arquivo original temporário fisicamente.

alter database tempfile 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP04.DBF' 
  drop including datafiles;

SELECT tablespace_name, file_name, status FROM dba_temp_files;

Se for no diretório verá que o arquivo temp04.dbf foi delatado

-----------------------------------------------------------------------------------------------------------------------------

E SE QUISERMOS ALTERAR O NOME DO TEMP05.DBF PARA OUTRO NOME, 
PARA SEGUIR ALGUMA CONVENSAO DA EMPRESA?

LAB

alter session set container=ORCLPDB;

SET LINES 3000
SET PAGES 1000
COLUMN tablespace_name FORMAT A39
COLUMN file_name FORMAT A39

SELECT tablespace_name, file_name, status FROM dba_temp_files;

alter database tempfile 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP05.DBF' offline;
SELECT tablespace_name, file_name, status FROM dba_temp_files;

- Va no sistema operacional e altere o nome do arquivo para por exemplo 
CLIENTE_TEMP05.DBF
C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\
SELECT tablespace_name, file_name, status FROM dba_temp_files;

- Renomeie o arquivo temporário. Informe ao banco de dados onde está o novo local ou a 
  mudanca de nome apenas, mantendo no mesmo local. 
  Poderia ter sido alterado o local tambem, usando este método.

alter database rename file 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TEMP05.DBF' 
  to 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\CLIENTE_TEMP05.DBF';

SELECT tablespace_name, file_name, status FROM dba_temp_files;

- Coloque o arquivo renomeado ou que foi mudado para outro local, 
  para online novamente:

alter database tempfile 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\CLIENTE_TEMP05.DBF' online;

SELECT tablespace_name, file_name, status FROM dba_temp_files;


------------------------------------------------------------------------------------------------------------------------------------------------

UNDO TABLESPACES 

O Undo Tablespace (ou tablespace de "undo") é um componente fundamental no sistema de 
gerenciamento de banco de dados Oracle. 
Ele desempenha um papel crítico no suporte a transações e controle de concorrência 
em um ambiente de banco de dados.

O Undo Tablespace é usado para armazenar informações de "undo" ou "rollback". 

Aqui estão os principais pontos a serem compreendidos sobre o Undo Tablespace:

- Quando uma transação é executada em um banco de dados Oracle, todas as mudanças feitas 
  por essa transação são temporariamente armazenadas no Undo Tablespace previamente até 
  um commit ser executado, e assim a transacao ser garantida 
  no tablespace permanente ou revertida para a situação do dado anterior com a execução 
  de um processo de rollback.

- Undo tablespace permite que o sistema mantenha um histórico de todas as alterações 
  feitas por uma transação, de modo que, se necessário, 
  a transação possa ser desfeita (ou "rollback") para reverter as alterações. 
  O Undo Tablespace é essencial para garantir 
  a consistência e a integridade dos dados em um banco de dados Oracle.

- *** AINDA o Undo tablespace é utilizado para manter o versionamento dos dados 
  anteriores, caso por exemplo um processo de select inicie e no meio desta
leitura um outro processo altere dados que serão lidos pelo select e o "commita", 
podendo assim trazer problemas de inconsistencia do select.
O oracle irá manter o snapthot (retrato) dos dados, quando do inicio do select, 
mesmo que outros dados tenham sido alterados por outros processos
de update no meio da execucao do select. Os dados que estavam no tablespace undo, 
quando do update, serão mantidos até que o processo de select que estava
rodando termine, para poderem ser liberados no undo tablespace para novos dados 
ocuparem este espaco.

O Oracle Database gerencia automaticamente o Undo (desfazer). 
Normalmente não há necessidade de intervenção do DBA. 

DICA: Os registros de desfazer fornecem consistência de leitura, 
  sem bloqueios (lock otimistas) mantendo a imagem anterior dos dados para usuários 
  que acessam os dados ao mesmo tempo que outro usuário os altera. O MYSQL e PostGresql 
  por padrão também trabalham da mesma forma, enquanto 
  o SQL SERVER trabalha por padrão com lock pessimistas, o que muitas vezes traz problemas
  de performance no SQL SERVER, porque select podem bloquear
  updates e updates podem ser bloqueados enquanto selects estiverem sendo rodados, 
  mas isto é facilmente modificado em um parametro do banco de dados 
  do sql server. Alguns DEV usam de forma errada a clausula no sql server, 
  with (nolock) com o comando SELECT, o que pode trazer leituras inconsistentes.

-----

*** CENÁRIOS (INSERT, UPDATE E DELETE OCORRENDO. 

O que ocorre na RAM, no disco, no redo_log no undo tablespace quando ocorre um commit 
ou rollback?

Início da Transação (INSERT, UPDATE ou DELETE):

Quando um usuário emite um comando INSERT, UPDATE ou DELETE, uma nova transação 
é iniciada.

Memória RAM:

Os dados afetados pela transação, como os registros a serem inseridos, atualizados 
ou excluídos, são armazenados na memória RAM (em uma área de cache do buffer do Oracle). 
Isso permite que o Oracle processe e manipule as alterações antes de gravá-las no disco.

Undo Tablespace:

Durante a transação, as informações sobre as alterações realizadas são registradas 
no Undo Tablespace 
(o versionameno dos dados, o valor do dado anterior e o novo valor).
Isso permite que as transações sejam revertidas (rollback) se necessário. 
As informações de "undo" são usadas para desfazer alterações não confirmadas e para dar 
acesso a processos que iniciaram uma leitura
e para manter a consistencia da leitura, precisa ler os dados que já estavam confirmados, 
mesmo que durante este momento de leitura 
outro processo comecou a alterar o mesmo dado. Neste caso, vale o retrato do dado no 
inicio do SELECT sobre os dados ja comitados anteriormente.

Redo Log:
https://docs.oracle.com/en/database/oracle/oracle-database/19/admin/managing-the-redo-log.html#GUID-BC1F1762-0BB1-4218-B7AF-6160C395AAE4

Simultaneamente as mudanca dos dados no buffer cache, todas operacoes 
SQL de mudanças (insert, update e delete) feitas durante 
a transação, confirmadas com commit ou nao,  
são registradas nos arquivos de redo log que ficam no disco.
Esses registros são chamados de "redo entries" e são armazenados nos arquivos de redo log 
para fins de recuperação após falhas do oracle por exemplo ou 
processo de recovery database.

Commit da Transação (CONFIRM):

*** Quando o usuário emite o comando COMMIT de forma manual ou quando é feito 
    pela aplicação, a transação é confirmada em nivel de buffer(RAM) do Oracle 
*** e confirmada no buffer do redo_log e no file em disco do no redo_log 
    e no undo tablespace como uma transacao confirmada. 
*** Após o commit aplicado, os dados alterados pela transação agora estão disponíveis 
    para outros usuários. Se existisse um outro processo lendo os dados, 
*** para manter a consistencia do retrato dos dados(SNAPTSHOT), no momento que o select 
    comecou, o oracle irá buscar estes dados, mesmo que foram alterados 
*** e commitados, no tablespace undo, para manter a consistencia da query, no momento 
    do inicio da execucao, de acordo com o retrato dos dados.
*** Após alguns instantes é gravada de forma assincrona no tablespace permanente 
    no disco (datafile) por um operador chamado checkpoint.

Rollback da Transação (ROLLBACK):

*** Se o usuário emite um comando ROLLBACK, todas as alterações não confirmadas 
    (SEM COMMIT) feitas durante a transação são desfeitas.
*** O Oracle usa as informações do Undo Tablespace para reverter as alterações para o 
    estado anterior à transação e se há uma falha de Oracle
*** do server, de energia, o Oracle irá utilizar os files do redo_log para restaurar o 
    banco de dados a um estado consistente, lendo as transacoes
*** salvas dentro destes arquivos que foram commitadas e ainda não garantidas no data 
    file final, e ai irá realizar um processo chamado REDO, 
*** ou seja, garantindo-as no tablespace permanente (datafiles) e vai usar a 
    undo tablespace que está no disco para verificar as transacoes que estavam
*** na undo tablespace e no file de redo_lo, sem o commit, e vai fazer o rollback, 
    retornando para os dados anteriores que estavam na undo tablespace.
*** e irá fazer uma limpeza depois nas transações que estavam no undo tablespace 
    e redo_log, sem o commit.

DIFERENCAS REDO_LOG E UNDO TABLESPACE

O Redo Log e o Undo Tablespace têm funções diferentes mas complementares, e o Redo Log é
principalmente usado para recuperação após falhas do Oracle, 
enquanto o Undo Tablespace é usado para manter o histórico de versões dos dados e 
suportar a capacidade de desfazer (rollback) transações 
enquanto o serviço Oracle está online, mas em um processo de recuperação do Oracle, 
serão utilizados o file do undo tablespace e files do redo-log
para retornar o banco para um estado consistente.

Aqui estão as principais diferenças:

Redo Log:

O Redo Log é um conjunto de arquivos que registra todas as mudanças feitas nos dados 
do banco de dados em tempo real.

Sua principal funcao é garantir a recuperação após falhas do servico Oracle, como uma 
falha de energia, uma falha de servidor, uma reinicialização do Oracle 
ou qualquer outro evento que possa interromper o funcionamento normal do banco de dados.
Permite que o Oracle recrie todas as alterações que ocorreram no banco de dados e deixe 
todo o banco de dados oracle em estado consistente

Os registros de redo log são gravados ANTES que os dados sejam realmente modificados 
nos arquivos de dados do banco de dados, 
seguindo o conceito de "write-ahead logging" (WAL). 
*** Estes arquivos ainda podem ser usados para um recovery do banco de dados em um 
momento exato do tempo.

Undo Tablespace:

O Undo Tablespace é usado para manter um histórico de versões dos dados, permitindo a 
reversão (rollback) de transações não confirmadas (commit).
Cada transação que modifica dados cria informações de "undo" no Undo Tablespace. 
Isso inclui versões anteriores dos dados afetados.
O Undo Tablespace permite que transações sejam revertidas (rollback) para o estado dos
dados confirmados ao ultimo commit, se necessário.

Ainda são usados para versionamento dos dados, permitindo que transacoes como select nao 
bloqueie transacoes como updates e vice versa, o que 
ocorre por padrão no SQL SERVER, por exemplo, a não ser que se mude um padrão de lock 
pessimista do SQL SERVER para otimista, como ocorre com o Oracle, MYSQL e PostgreSQL.

O file de undo tablespace ainda é usado como apoio pela Oracle, apos uma falha em nivel 
de servico oracle ou servidor, para retornar os dados anteriores
comitados, se a falha ocorreu quando processos de alteracao ainda estavam ativos e 
dados alterados ainda não tinham sido comitados.

LAB

Vamos ver o nome da UNDO TABLESPACE criada na instalacao do Oracle:

- Quais os tablespaces existentes e se estão online.

SELECT tablespace_name, contents, status, extent_management, allocation_type
 FROM dba_tablespaces;

- Onde o undo está e se está marcado como auto extensivel.

SELECT tablespace_name, file_name, autoextensible
 FROM dba_data_files
  WHERE tablespace_name = 'UNDOTBS1';


-----------------------------------------------------------------------


SHOW PARAMETER UNDO;

Resultado:

temp_undo_enabled (boolean): 
Este parâmetro indica se o espaço de "undo" temporário está habilitado (TRUE) 
ou desabilitado (FALSE). 
O espaço de "undo" temporário é usado para armazenar informações de "undo" para operações 
temporárias, como ordenacao em disco. No seu caso, está configurado como FALSE, o que 
significa que o espaço de "undo" temporário não está habilitado para esta operacao.
Pode deixar assim, porque não irá na grande maioria das vezes recuperar dados de tabelas 
temporárias que são usados para operacoes temporárias como um order by em um select.

undo_management (string): Este parâmetro especifica o método de gerenciamento de espaço 
de "undo". 
No seu caso, está configurado como "AUTO", o que significa que o Oracle Database 
escolherá automaticamente 
entre o método de gerenciamento de "undo" tradicional (RBS - Rollback Segments) e o novo 
método de gerenciamento 
de "undo" (UNDO Tablespace) com base na versão do banco de dados e nas 
configurações (padrao a partir da verso 9c do oracle).
Observação:O gerenciamento de espaço para segmentos de reversão é complexo. 
A Oracle recomenda fortemente deixar o banco de dados no modo de gerenciamento 
automático de desfazer. Pode deixar o padrão.

undo_retention (integer): Esse parâmetro especifica o período de retenção, em segundos, 
para o "undo" no banco de dados. 
No padrão, está configurado como 900 segundos (15 minutos). Isso significa que as 
informações já comitadas no "undo" serão retidas 
por até 15 minutos antes de serem descartadas automaticamente, a menos que sejam 
necessárias para atender a transações em andamento.
Poderá deixar assim ou aumentar para 1800, 2400, ou outro valor, se quiser desfazer 
transacoes mesmo comitadas. Iremos ver como fazer isto.

undo_tablespace (string): Este parâmetro especifica o nome do tablespace de "undo" 
que está atualmente em uso. 
No padrão, o tablespace de "undo" é chamado "UNDOTBS1".
Pode deixar o padrão.

Se quiser alterar alguns dos parametros, por exemplo, o tempo de retencão para 40 minutos, rodar:

alter system set undo_retention = 2400;
SHOW PARAMETER UNDO;

- Se precisar de mais informacoes sobre UNDO
SELECT * FROM v$parameter WHERE name LIKE '%undo%';


*** UNDO RETENTION: O padrão é (900 segundos) 15 minutos para dados alterados e comitados 
ficarem no undo tablespace, e o proprio oracle 
poderá de forma dinamica alterar este valor se estiver rodando por exemplo grandes 
processos que fazem update, delete, inserts
e que ainda não foram comitados, se existirem outros processos no mesmo momento lendo 
estas informacoes e precisarem terem acesso ao snaptshot(dados comitados anteriormente).

Mesmo processos comitados que alteraram dados, mas que tenham outros processos lendo os 
dados por exemplo com o comando select, estes dados versionados irão ficar no 
undo tablespace para garantir a consistencia do SELECT 
como uma fotografia dos dados, no momento que o select iniciou. Quando o select terminar, 
e havendo necessidade, o Oracle
irá fazer uma limpeza nos dados alterados e já comitados na undo tablespace.

--

Atencao ao campo: autoextensible

O gerenciamento automático de UNDO - desfazer é o modo padrão para um banco de dados 
Oracle recém-instalado. 
Um tablespace de undo com extensão automática denominado UNDOTBS1 é criado automaticamente
quando você cria o banco de dados Oracle.

## Você também pode criar explicitamente um tablespace UNDO, mas existe apenas 1 tablespace 
UNDO sendo usado pelo Oracle.

Você gerencia tablespaces de undo executando tarefas como criá-los, alterá-los e 
eliminá-los. 
Você também pode alterar espaços de undo e estabelecer cotas de users/schemas 
para espaço de undo, mas cuidado com isto, porque
se vc definir quota para users/schemas e indicar que o undo tablespace terá valor fixo 
e nao poderá crescer, porderá ter problemas de processos
de update, insert e delete no meio da execucao de um processo e todas as alteracoes 
iráo gerar erros e rollbacks.

O ajuste automático da retenção de undo normalmente obtém melhores resultados do que um 
tablespace de undo de tamanho fixo então
evite alterar o modo padrão autoextensible para manual, para evitar problemas na produção. 

ATENCAO:

Quando a instância do banco de dados é iniciada, o banco de dados seleciona 
automaticamente o primeiro tablespace de undo disponível. 
Se nenhum tablespace de undo estiver disponível, a instância será iniciada sem um 
tablespace de undo e armazenará registros 
de undo no tablespace SYSTEM. Isso não é recomendado e uma mensagem de alerta é gravada 
no arquivo de log de alerta 
para avisar que o sistema está em execução sem um tablespace UNDO.

*** Se o banco de dados contiver vários tablespaces de undo, você poderá especificar 
opcionalmente na inicialização 
que deseja usar um tablespace de undo específico como default. Isso é feito definindo 
o parâmetro UNDO_TABLESPACE 
de inicialização que ainda iremos ver, conforme mostrado neste exemplo:

UNDO_TABLESPACE = undotbs_01

Você não pode criar objetos de banco de dados em um tablespace de undo. 
Ele é reservado para dados de desfazer gerenciados pelo sistema.

--

GARANTIA DE RETENCAO

UNDO RETENTION

Para garantir o sucesso de consultas de longa duração, você pode habilitar a garantia 
de retenção.

- Se a garantia minima configurada de retenção estiver habilitada 
(tempo minimo definido para oracle liberar do undo as transacoes já comitadas)
, a retenção mínima de UNDO especificada será garantida e neste caso 
o banco de dados nunca sobrescreverá dados no undo já marcados como commit), 
mesmo que isso signifique que as transações que estejam rodando, inserindo, 
alteram ou deletando dados
falhem devido à falta de espaço no tablespace de undo. 

EXPLICANDO MELHOR: iMAGINE UMA SITUACAO DE VOCE DEIXAR CONFIGURADO 24 HORAS PARA 
UNDO RETENTION. 
O espaco no disco já estava livre em 30% e voce deixou o UNDO TABLESPACE 
COM AUTOEXTEND(padrao) e chegou um insert, ou update ou delete que vai 
alterar 10 gybytes de dados e voce não sabia, porque veio de outro user, ou um job 
agendado ou aplicacao. No meio da execucao do processo, 
que está rodando como um job as 2:00AM, voce pode ter estouro do seu UNDO TABLESPACE 
SE DEFINIU UM TAMANHO MAXIMO OU 
MESMO DO DISCO E AI PARAR sistemas de missao critica ou mesmo parar outros processos 
de ALTERACAO E NAO TER NEM ESPACO PARA FAZER O ROLLBACK 
E ASSIM PARAR TODO O ORACLE.
ENTAO, EVITE MUDAR O PADRAO DO ORACLE DE NAOGARANTIA DE RETENCAO PARA GUARANTIA. 
Vamos ver como fazer isto nos laboratórios a seguir.

DO MESMO MODO, Se alterar o modo de autoextend para fixo, poderá ter também o problema de,
alcancando o limite do tamanho fixo do tablespace, operacoes de alteracao
falharem. O problema maior de falta de espaco no disco e parada total do Oracle talvez 
nao ocorra, mas poderá ter problemas sérios também 
de aplicacoes parando de funcionar devido ao não crescimento automatico do undo tablespace
para novas operacoes de insert, update e delete, portanto
nao altere também este valor para fixo, a não ser de forma controlada e monitorada. 

Em qualquer dos casos, deve ser monitorado o percentual disponivel dos tablespaces 
alocados e do espaco em disco disponivel.

- Para confirmar que o tablespace undo está com autoextend ligado:

SELECT tablespace_name, file_name, autoextensible
  FROM dba_data_files
  WHERE tablespace_name IN 
  (SELECT tablespace_name FROM dba_tablespaces WHERE contents = 'UNDO');

- Você pode usar a visualização DBA_TABLESPACES para determinar a configuração ~
  de garantia de retenção para o tablespace de undo. 
  Uma coluna chamada RETENTION contém um valor GUARANTEE, NOGUARANTEE ou NOT APPLY, 
  onde NOT APPLY é usado para espaços de tabela diferentes do espaço 
  de tabela de desfazer (UNDO).

SELECT tablespace_name, retention from dba_tablespaces;

Se a garantia de retenção não estiver habilitada, 
o banco de dados poderá sobrescrever dados no undo já comitadados, quando o espaço
estiver critico.
Esta opção está desativada por padrão, por ser mais segura para o ambiente de uma 
forma geral.

AVISO:Habilitar a garantia de retenção pode causar falha em diversas operações DML. 
Use com cuidado.
https://docs.oracle.com/en/database/oracle/oracle-database/21/admin/managing-undo.html#GUID-FE48AEC0-64AE-4431-8A29-CD4EA15E6548

------------------------------------------------

LAB

- Vamos rodar o comando abaixo para ver o padrao do UNDO RETENTION:

SELECT TABLESPACE_NAME, retention
 FROM dba_tablespaces where CONTENTS = 'UNDO' ;

- Vamos rodar este comando para ver com o undo tablespace que está sendo usado:
SHOW PARAMETER UNDO;

undo_tablespace   string  UNDOTBS1

- Vamos alterar o padrao de retention NOGUARANTEE para GUARANTEE 
ALTER TABLESPACE UNDOTBS1 RETENTION GUARANTEE;

SELECT TABLESPACE_NAME, retention
  FROM dba_tablespaces where CONTENTS = 'UNDO' ;

- Vamos ver se os file(s) do tablespace esta marcado com autoextensivel. 

SELECT file_name, autoextensible
 FROM dba_data_files
 WHERE tablespace_name = 'UNDOTBS1';

ALTER TABLESPACE UNDOTBS1 AUTOEXTEND OFF;

ERROR at line 1:
ORA-32773: operation not supported for smallfile tablespace UNDOTBS1

OBS: TERIAMOS QUE CRIAR UM NOVO UNDO TABLESPACE DO TIPO BIGFILE E DEFENIR
ELE COMO PADRAO E MUDAR PARA AUEXTEND OFF, MAS NAO É ACONSELHAVEL ESTA OPERACAO.
JA VIMOS COMO CRIAR UM TABLESPACE DO TIPO BIGFILE

CREATE BIGFILE UNDO TABLESPACE novo_undo_ts;
ALTER SYSTEM SET UNDO_TABLESPACE = novo_undo_ts;
ALTER TABLESPACE novo_undo_ts AUTOEXTEND OFF;

Para verificar que ele agora é o default undo tablespace
SELECT value FROM v$parameter WHERE name = 'undo_tablespace';

Para retornar para antigo undo tablespace como padrao:
ALTER SYSTEM SET UNDO_TABLESPACE = UNDOTBS1;
SELECT value FROM v$parameter WHERE name = 'undo_tablespace';

Para deletar o tablespace bigfile criado e o datafile:
DROP TABLESPACE novo_undo_ts INCLUDING CONTENTS AND DATAFILES;

- Vamos alterar o periodo de retencao para 2 dias.

SHOW PARAMETER UNDO;
----------------- ------- -------- 
temp_undo_enabled boolean FALSE    
undo_management   string  AUTO     
undo_retention    integer 2400     
undo_tablespace   string  UNDOTBS1 

ALTER SYSTEM SET UNDO_RETENTION = 172800;

SHOW PARAMETER UNDO;

NAME              TYPE    VALUE    
----------------- ------- -------- 
temp_undo_enabled boolean FALSE    
undo_management   string  AUTO     
undo_retention    integer 172800   
undo_tablespace   string  UNDOTBS1 

- Vamos voltar ao padrao:
ALTER TABLESPACE UNDOTBS1 RETENTION NOGUARANTEE;

SELECT TABLESPACE_NAME, retention
 FROM dba_tablespaces where CONTENTS = 'UNDO' ;

FONTES:

VIDEOS E MATERIAL DA ORACLE INTERESSANTES (estão em ingles, 
mas veja o tradutor do youtube para portugues, se precisar:

https://www.youtube.com/watch?v=sttck5pF_X0&t=4s&ab_channel=AltGuru
https://www.youtube.com/watch?v=McGlLNbkflo&t=1s&ab_channel=WealthofWisdom
https://www.youtube.com/watch?v=8PsovNJ-anU&ab_channel=WealthofWisdom
https://www.youtube.com/watch?v=XPEGjr5xLtY&t=1s&ab_channel=AliNaveed

https://docs.oracle.com/en/database/oracle/oracle-database/21/admin/managing-undo.html#GUID-2C865CF9-A8B5-4BF1-A451-E8C08D3611F0


----------------------------------------------------------------------------------------------

LAB

Para ver o tamanho do file do undo tablespace no disco, rode:

SELECT t.tablespace_name,
       ROUND(SUM(d.bytes) / 1024 / 1024, 2) AS tamanho_em_mb,
       d.file_name
 FROM dba_tablespaces t
 INNER JOIN dba_data_files d ON t.tablespace_name = d.tablespace_name
 WHERE t.contents = 'UNDO'
 GROUP BY t.tablespace_name, d.file_name;

REFORCANDO...

Por padrão, o tablespace de "undo" (UNDOTBS) no Oracle Database é configurado para 
aumentar automaticamente quando necessário. 
Isso significa que, quando o Oracle determina que o espaço disponível no tablespace 
de "undo" está se esgotando 
e não é suficiente para acomodar as operações de "undo" em andamento, ele aumentará 
automaticamente o tamanho do tablespace para acomodar as operações.

Essa capacidade de aumento automático como vimos é chamada de "autoextensão" e é uma 
configuração padrão na maioria das 
implementações do Oracle Database. A autoextensão é controlada pelos parâmetros de 
autoextensão do arquivo de dados associado ao tablespace de "undo".

No entanto, é importante monitorar o crescimento do tablespace de "undo" e dimensioná-lo 
adequadamente para atender às necessidades do sistema. Se o tablespace de "undo" não for 
dimensionado corretamente e a autoextensão não estiver habilitada, isso poderá resultar 
em problemas de espaço durante operações intensivas de "undo". Portanto, é aconselhável 
revisar e ajustar as configurações 
de autoextensão conforme necessário para garantir um desempenho eficiente do sistema.

PODEMOS AUMENTAR O DATAFILE DO UNDO TABLESPACE PARA GARANTIR UMA AREA 
CONTINUA NO DISCO, CONFIGURANDO ATE MESMO ATE O LIMITE DO DISCO 
(COM TIPO BIGFILE), SE O DISCO FOR EXCLUSIVO PARA O UNDO TABLESPACE.
SE O UNDO TABLESPACE FOR DO TIPO BIGFILE PODEMOS ALTERAR O TAMANHO
RAPIDAMENTE COM O COMANDO: ALTER TABLESPACE UNDOTBS1 RESIZE XG; 
PARA JA ALOCAR UM TAMANHO MAIOR NO DISCO PARA EVIAR FICAR FAZENDO AUTOEXTEND 
AUTOMATICO, MAS PARA ISTO O UNDO TABLESPACE JA DEVERIA TER SIDO MUDADO PARA BIGFILE
COMO VIMOS.
-------------------------------------------------------------------------------------------------------------------

LAB

- Vamos verificar qual o undo tablespace está sendo usado

sqlplus sys as sysdba
pass:oracle123

alter session set container=ORCLPDB;

SHOW PARAMETER UNDO;

NAME                                 TYPE        VALUE
------------------------------------ ----------- ------------------------------
temp_undo_enabled                    boolean     FALSE
undo_management                      string      AUTO
undo_retention                       integer     900
undo_tablespace                      string      UNDOTBS1

- Vamos criar um novo tablespace de undo

create undo tablespace UNDOTBS2 
  DATAFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\NEWUNDOTBS02.DBF' SIZE 100M;

- Vamos criar um novo permanente tablespace

create tablespace testnew DATAFILE 'C:\APP\VBOXUSER\ORADATA\ORCL\ORCLPDB\TBSPACEtest.dbf' 
  SIZE 10M AUTOEXTEND ON NEXT 50M MAXSIZE UNLIMITED;

- Vamos criar uma tabela neste tablespace permanente. 
OBS: NAO SE PODE CRIAR TABELAS EM UNDO TABLESPACES

create table test_tabela(txt char (100)) tablespace testnew;

- Vamo inserir dados nesta tabela

insert into test_tabela values ('valorstring1');
insert into test_tabela values ('valorstring2');
select * from test_tabela; 
-- mesmo sem commit, esta sessao que fez insert ve os dados, mas as outras sessoes nao, 
porque o dado nao foi comitado.

Abra uma nova janela DOS, e rode:
sqlplus sys as sysdba
pass: oracle123

alter session set container=ORCLPDB;

select * from test_tabela;

Retorne para a janela anterior onde fez os inserts e rode:
commit;

retorne na outra janela, e rode novamente:
select * from test_tabela;

Agora verá os dados, porque foram comitados, ou seja, confirmados no buffer (memoria ram) e no redo_log,
Se o oracle precisasse tirar estes dados da memória, devido a outros processos, 
este select irá buscar no tablespace permanente no disco,
e aqui que entra um dos maiores problemas de performance em banco de dados, 
ou seja, leitura em disco ao inves da leitura dos dados em memória.
Por isto, deverá verificar se a memória fisica é suficiente e se o Oracle está 
configurado para acesso 
a memória fisica do servidor disponivel, mas isto veremos depois.

REDO_LOG

Ainda, cada comando insert, foi gerado tambem no buffer do redo_log e no 
file do redo_log no disco, PODENDO GRAVAR O INSERT ATE MESMO SEM O COMMIT
NO FILE DO REDO_LOG SE NAO HOUVER ESPACO SUFICIENTE NO BUFFER DO REDO_LOG, DEVIDO 
OUTRAS OPERACOES SIMULTANEAS.

Neste caso os inserts foram garantidos com o commit depois e marcados no file 
do redo_log. Os dados inseridos estão no buffer do Oracle (ram) e outras sessoes 
já enchergam esta mudança no buffer, sem precisar ir no 
disco que seria mais lento, a nao ser se o dado saisse da memoria ram, 
para alocar novos dados, talvez por falta de espaco na ram para o Oracle 
neste caso.

Se houver um crash agora do Oracle, um problema do server, energia e o oracle 
voltar, todos os dados que estavam na RAM (BUFFER)
foram perdidos, mas na reinicializacao do Oracle, será visto as alteraçoes que 
estavam no redo_log commitados mas não salvos 
no tablespace permanente/datafile dos dados no disco e será feito um REDO para o 
arquivo final e as alteracoes que estavam no redo_log
mas nao foram garantidos com o commit, será feito um rollback

*** De segundo em segundo (média 3 segundos) de forma assincrona, um operador 
chamado checkpoint verifica os dados no cache do buffer (memória ram) alterados 
e confirmados com commit no redo_log e faz um flush dos dados 
que estao na memoria ram (buffer cache) para o datafile no tablespace permantente.

Um checkpoint é um ponto no tempo em que o Oracle Database grava todas as 
alterações de dados confirmadas
do cache de buffer (também conhecido como cache SGA) de forma assincrona para os 
arquivos de dados no disco (datafile). 
Isso ajuda a garantir a consistência e a integridade dos dados no banco de dados,
 e de forma performatica por que faz de forma assincrona.

Isso ajuda ainda a reduzir o número de operações de recuperação 
(a serem lidos do redo_log) necessárias em caso 
de falha do servidor e garante que os dados no disco estejam 
em um estado consistente.

O Oracle Database executa checkpoints automaticamente em segundo plano. 

Podemos forçar para este operador ser executado de forma manual:

Vamos agora na janela onde fizemos os inserts e o commit e vamos forcar 
um checkpoint:

alter system checkpoint;
OBS: AQUI É APENAS UMA CURIOSIDADE, PORQUE PELO TEMPO O OPERADOR JA FOI 
EXECUTADO EM SEGUNDO PLANO PELO ORACLE.

- Vamos verificar qual o arquivo redo_log está sendo utilizado neste momento:

select member, l.status from v$log l, v$logfile f where l.group# 
 = f.group# and l.status = 'CURRENT';

C:\APP\VBOXUSER\ORADATA\ORCL\REDO01.LOG
CURRENT

- Vamos verificar se os dois inserts (valorstring1, valorstring2) que fizemos 
se estão dentro do 
redo log file que é o que está sendo usado 
agora pelo Oracle, quando eu fiz este laboratório, mas deve mudar no proximo 
start do Oracle, entao confirme
o nome redo0x abaixo que está sendo usado.
C:\APP\VBOXUSER\ORADATA\ORCL\REDO01.LOG

Abra uma nova janela CMD para o DOS, e rode

findstr "valorstring" "C:\APP\VBOXUSER\ORADATA\ORCL\REDO01.LOG"

Procure estas palavras valorstring1, valorstring2 dentro do arquivo, comprovando 
assim que o Oracle guarda estas informacoes comitadas no redo_log

- Faça um novo insert mas não de commit

insert into test_tabela values ('valorstring6');
insert into test_tabela values ('valorstring7');

- Agora vamos ver se existem dados inseridos, que foram comitados ou nao 
no file do redo_log. Pode aparecer ou nao a depender da utilizacao da area de buffer 
do redo_log mas se aparecer vai estar marcado como ainda nao comitado no file do redo_log.

Rode:

findstr "valorstring" "C:\APP\VBOXUSER\ORADATA\ORCL\REDO01.LOG"

- Agora retorne na janela 2 e rode novamente:

select * from test_tabela;

valorstring1
valorstring2

- Retorne na janela 1 onde fez os inserts e rode:

select * from test_tabela;

valorstring1
valorstring2
valorstring3
valorstring4

Faça um rollback nesta janela 
rollback;
select * from test_tabela;

O Oracle vai registrando no buffer do redo_log e no file do redo_log todas as operacoes, 
incluindo os comandos commit e rollback, 
antes de salvar as transacoes garantidas no tablespace permanente/datafile, 
o que é conhecido como WAL, como já falamos.
Isso faz parte do mecanismo de recuperação do Oracle para garantir a durabilidade e a 
capacidade de recuperação dos dados em caso de falha.

Quando você faz um ROLLBACK em uma transação que inclui operações de INSERT, o Oracle 
não remove as informações de INSERT do redo log. 
Em vez disso, ele registra um comando de ROLLBACK no redo log para indicar que a 
transação foi desfeita e que as alterações não confirmadas não devem ser aplicadas 
no datafile permanente.

A razão pela qual as informações de INSERT permanecem no redo log, mesmo após 
um ROLLBACK, é garantir a capacidade de recuperação 
do banco de dados, executando cada passo que estava no redo_log, entao na recuperacao, 
ele iria dar o insert e depois o rollback, se estas operacoes 
já não tivessem sidas garantidas no datafile final. As operacoes que estiverem no file 
do redo_log sem commit e sem rollback, estas serão desfeitas.
Resumindo, se ocorrer uma falha após um INSERT mas antes de um COMMIT, o Oracle em caso 
de parada brusca e recuperacao do server, irá usar as informações do redo log 
para reverter a operação de INSERT e manter a consistência dos dados.

VAMOS DELETAR OS TABLESPACES CRIADOS

DROP TABLESPACE UNDOTBS2 INCLUDING CONTENTS AND DATAFILES;
DROP TABLESPACE testnew INCLUDING CONTENTS AND DATAFILES;

-------------------------------------------------------------------------------------------------------------------------------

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

