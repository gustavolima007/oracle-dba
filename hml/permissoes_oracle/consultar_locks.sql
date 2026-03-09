-- Objetos bloqueados no banco
SELECT
    lo.oracle_username,
    lo.os_user_name,
    lo.session_id,
    lo.locked_mode,
    o.owner,
    o.object_name,
    o.object_type
FROM v$locked_object lo
JOIN dba_objects o ON o.object_id = lo.object_id
ORDER BY lo.session_id;

-- Detalhes da sessão que está segurando lock
SELECT
    s.sid,
    s.serial#,
    s.username,
    s.status,
    s.sql_id,
    s.event,
    s.seconds_in_wait
FROM v$session s
WHERE s.sid IN (
    SELECT DISTINCT session_id FROM v$locked_object
)
ORDER BY s.seconds_in_wait DESC;
