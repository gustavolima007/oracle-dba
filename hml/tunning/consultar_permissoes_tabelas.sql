-- Permissões diretas em tabelas para um usuário
-- Troque 'USUARIO_ALVO' pelo usuário desejado
SELECT
    owner,
    table_name,
    grantee,
    privilege,
    grantable
FROM dba_tab_privs
WHERE grantee = UPPER('USUARIO_ALVO')
ORDER BY owner, table_name, privilege;

-- Permissões de tabela concedidas por role ao usuário
-- Troque 'USUARIO_ALVO' pelo usuário desejado
SELECT
    r.grantee AS usuario,
    r.granted_role,
    p.owner,
    p.table_name,
    p.privilege
FROM dba_role_privs r
JOIN role_tab_privs p ON p.role = r.granted_role
WHERE r.grantee = UPPER('USUARIO_ALVO')
ORDER BY r.granted_role, p.owner, p.table_name;
