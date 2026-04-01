-- ==================================================================================
-- Script para auditoria e investigação de privilégios de um usuário no Oracle
-- Substitua '01701805' pelo nome do usuário que deseja auditar.
-- Lembre-se: no Oracle, nomes de usuário em views de dicionário (DBA_%) geralmente são UPPERCASE.
-- ==================================================================================

-- 1. Privilégios de Sistema concedidos DIRETAMENTE ao usuário
-- (Ex: CREATE SESSION, CREATE TABLE, DROP ANY TABLE)
SELECT *
FROM DBA_SYS_PRIVS
WHERE GRANTEE = '01701805';

-- 2. Privilégios de Objeto concedidos DIRETAMENTE ao usuário
-- (Ex: SELECT em uma tabela, EXECUTE em uma procedure)
SELECT *
FROM DBA_TAB_PRIVS
WHERE GRANTEE = '01701805';

-- 3. Roles concedidas ao usuário
-- Retorna os agrupamentos de permissões (ex: DBA, CONNECT, RESOURCE ou customizadas)
SELECT *
FROM DBA_ROLE_PRIVS
WHERE GRANTEE = '01701805';

-- 4. Privilégios de Objeto concedidos Específicos em COLUNAS
-- Privilégios granulares em colunas específicas de uma tabela.
SELECT *
FROM DBA_COL_PRIVS
WHERE GRANTEE = '01701805';

-- 5. Privilégios Super Especiais (Permissões de ADMIN de Banco de Dados)
-- (Ex: Permissão de login como SYSDBA, SYSOPER, SYSBACKUP, SYSDG)
SELECT *
FROM V$PWFILE_USERS
WHERE USERNAME = '01701805';

-- 6. Limites Restritivos do Usuário (Quotas)
-- Investiga o quanto este usuário pode escrever nos datafiles de cada tablespace
SELECT *
FROM DBA_TS_QUOTAS
WHERE USERNAME = '01701805';

-- 7. Privilégios Herdados por Roles (Hierarquia Básica)
-- Exibe não apenas a Role que o usuário tem, mas o que aquela Role oferece de objeto
SELECT r.GRANTED_ROLE, p.*
FROM DBA_ROLE_PRIVS r
JOIN DBA_TAB_PRIVS p ON r.GRANTED_ROLE = p.GRANTEE
WHERE r.GRANTEE = '01701805';

-- ==================================================================================
-- [AVANÇADO] Geração rápida do código que recria os privilégios desse usuário
-- Útil caso o usuário seja apagado sem querer ou para migrar pra outro ambiente:
-- ==================================================================================

-- A. Recria Privilégios de Sistema
SELECT DBMS_METADATA.GET_GRANTED_DDL('SYSTEM_GRANT', '01701805') FROM DUAL;

-- B. Recria Privilégios em Objetos
SELECT DBMS_METADATA.GET_GRANTED_DDL('OBJECT_GRANT', '01701805') FROM DUAL;

-- C. Recria as Roles designadas
SELECT DBMS_METADATA.GET_GRANTED_DDL('ROLE_GRANT', '01701805') FROM DUAL;

-- ==================================================================================
-- [DIAGNÓSTICO PROFUNDO] Visão Hierárquica Completa (Roles dentro de Roles)
-- Caso o usuário '01701805' tenha uma role "X" que internamente possui outra role "Y"
-- ==================================================================================
SELECT 
  LEVEL,
  grantee,
  granted_role,
  admin_option
FROM 
  DBA_ROLE_PRIVS
START WITH grantee = '01701805'
CONNECT BY PRIOR granted_role = grantee
ORDER BY LEVEL;
