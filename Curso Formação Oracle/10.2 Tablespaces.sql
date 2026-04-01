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

