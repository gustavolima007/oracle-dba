-- Quem tem permissão em uma tabela específica
-- Troque 'OWNER_TABELA' e 'NOME_TABELA'
SELECT
    owner,
    table_name,
    grantee,
    privilege,
    grantor,
    grantable
FROM dba_tab_privs
WHERE owner = UPPER('OWNER_TABELA')
  AND table_name = UPPER('NOME_TABELA')
ORDER BY grantee, privilege;

-- Permissões de colunas (se houver)
-- Troque 'OWNER_TABELA' e 'NOME_TABELA'
SELECT
    owner,
    table_name,
    column_name,
    grantee,
    privilege
FROM dba_col_privs
WHERE owner = UPPER('OWNER_TABELA')
  AND table_name = UPPER('NOME_TABELA')
ORDER BY column_name, grantee;
