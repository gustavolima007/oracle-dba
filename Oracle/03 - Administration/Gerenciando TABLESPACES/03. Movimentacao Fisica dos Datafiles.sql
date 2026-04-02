-- ----------------------------------------------------------------------
-- Tópico: 03. Movimentação Física dos Datafiles
-- Objetivo: Mover fisicamente o arquivo .dbf para outro diretório/disco
-- ----------------------------------------------------------------------

-- ATENÇÃO: Esta operação causa indisponibilidade local para os objetos dessa tablespace.

-- 1. Conecte como SYSDBA no PDB ativo
-- conn sys/SuaSenha as sysdba
ALTER SESSION SET CONTAINER=ORCLPDB;

-- 2. Retirar a Tablespace do ar (Ficará Inacessível)
ALTER TABLESPACE tablespace_ssd_lab OFFLINE;

-- 3. Via Sistema Operacional (Ou ferramenta do SQLcl "host") mova o arquivo fisicamente.
-- IMPORTANTE: Garanta permissões de pastas pro usuário do SO que executa o banco.
-- No linux/SQLcl use comando 'host' para rodar shell interno:
HOST mv /tmp/tbspace_ssd_lab.dbf /tmp/NOVO_DIRETORIO_tbspace_ssd_lab.dbf

-- 4. Atualizar o Dicionário de Dados do Oracle para o novo caminho físico
ALTER TABLESPACE tablespace_ssd_lab
  RENAME DATAFILE '/tmp/tbspace_ssd_lab.dbf' 
  TO '/tmp/NOVO_DIRETORIO_tbspace_ssd_lab.dbf';

-- 5. Trazer o Tablespace de volta para o ar
ALTER TABLESPACE tablespace_ssd_lab ONLINE;

-- 6. Confirmando a mudança física do apontamento de disco
SET LINES 150
COLUMN file_name FORMAT A60
SELECT tablespace_name, file_name 
  FROM dba_data_files
 WHERE tablespace_name = 'TABLESPACE_SSD_LAB';
