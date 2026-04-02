-- ----------------------------------------------------------------------
-- Tópico: 01. Criar Tablespace e Usuário
-- Objetivo: Demonstrar a criação de tablespace, usuário e limites (quotas)
-- ----------------------------------------------------------------------

-- 1. Conecte como SYSDBA (SQLcl)
-- conn sys/SuaSenha as sysdba

-- 2. Mudar para o PDB (Pluggable Database) onde os objetos ficarão
ALTER SESSION SET CONTAINER=ORCLPDB;

-- 3. Criação de um Tablespace padrão com Autoextend (Crescimento automático)
-- Ajuste o caminho do disco (ex: C:\oracle\...) para o local da sua VM/Linux
CREATE TABLESPACE tablespace_novo_lab
  DATAFILE '/tmp/tbspace_novo_lab.dbf' SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- 4. Criação de um usuário associando a nova tablespace e dando limite de espaço
CREATE USER novo_user_lab
  IDENTIFIED BY SenhaForte123
  DEFAULT TABLESPACE tablespace_novo_lab
  QUOTA 30M ON tablespace_novo_lab;

-- 5. Dar privilégio de conexão e criação de tabelas ao usuário
GRANT CREATE SESSION, CREATE TABLE TO novo_user_lab;

-- 6. Conectar com o novo usuário e criar a tabela
-- conn novo_user_lab/SenhaForte123@localhost:1521/ORCLPDB

CREATE TABLE minha_tabela_lab (
    id NUMBER,
    nome VARCHAR2(50)
);

-- Inserindo alguns dados
INSERT INTO minha_tabela_lab (id, nome) VALUES (1, 'Teste Lab SQLcl');
COMMIT;

-- 7. (Opcional - Como SYSDBA de novo) Verificar em qual tablespace a tabela está
-- conn sys/SuaSenha as sysdba
SELECT table_name, tablespace_name
  FROM dba_tables
 WHERE owner = 'NOVO_USER_LAB';
