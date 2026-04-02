-- ----------------------------------------------------------------------
-- Tópico: 05. Exclusão de Tablespaces (Drop)
-- Objetivo: Demonstrar o jeito correto de excluir tablespaces com objetos
-- ----------------------------------------------------------------------

-- 1. Conecte como SYSDBA no PDB ativo
-- conn sys/SuaSenha as sysdba
ALTER SESSION SET CONTAINER=ORCLPDB;

-- 2. Tentar deletar o "tablespace_pequena" cru. (Isso dará ERRO)
DROP TABLESPACE tablespace_pequena;
-- ORA-01549: tablespace not empty, use INCLUDING CONTENTS option

-- 3. Deletando de forma correta e forçada (Incluindo os conteúdos)
DROP TABLESPACE tablespace_pequena INCLUDING CONTENTS;

-- 4. Verificando que sumiu as propriedades
SELECT table_name, tablespace_name
  FROM dba_tables
 WHERE tablespace_name = 'TABLESPACE_PEQUENA';
 
-- OBS: Note que dessa forma o arquivofísico '/tmp/tbspace_pequena.dbf' 
-- ainda permanecerá "boiando" no seu sistema operacional ocupando disco.

-- 5. Para DELETAR O LOGICO CONTEUDO E O ARQUIVO FISICO SO, rode com 'AND DATAFILES'
-- Exemplo na nossa tablespace_ssd_lab:
DROP TABLESPACE tablespace_ssd_lab INCLUDING CONTENTS AND DATAFILES;

-- 6. Removendo o Usuário que criamos lá na ETAPA 01.
DROP USER novo_user_lab CASCADE;

-- Limpeza total finalizada!
