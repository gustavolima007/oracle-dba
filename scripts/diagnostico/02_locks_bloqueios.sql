-- 02_locks_bloqueios.sql
-- Cadeia de bloqueios: sessao bloqueada -> sessao bloqueadora, com o objeto.
-- Somente leitura.
SET LINESIZE 220
COLUMN bloqueado FORMAT A22
COLUMN bloqueador FORMAT A22
COLUMN objeto FORMAT A40

SELECT w.sid || ',' || w.serial#        AS bloqueado,
       w.username                       AS usuario_bloqueado,
       b.sid || ',' || b.serial#        AS bloqueador,
       b.username                       AS usuario_bloqueador,
       o.owner || '.' || o.object_name  AS objeto,
       ROUND(w.seconds_in_wait)         AS seg_esperando,
       w.sql_id                         AS sql_bloqueado,
       b.sql_id                         AS sql_bloqueador
  FROM v$session w
  JOIN v$session b
    ON b.sid = w.blocking_session
  LEFT JOIN dba_objects o
    ON o.object_id = w.row_wait_obj#
 WHERE w.blocking_session IS NOT NULL
 ORDER BY w.seconds_in_wait DESC;
