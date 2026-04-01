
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


