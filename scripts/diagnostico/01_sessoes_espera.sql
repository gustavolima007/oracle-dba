-- 01_sessoes_espera.sql
-- Sessoes ativas agora: usuario, evento de espera, tempo esperando e SQL atual.
-- Somente leitura.
SET LINESIZE 220
COLUMN username FORMAT A18
COLUMN event FORMAT A38
COLUMN wait_class FORMAT A14
COLUMN sql_id FORMAT A14

SELECT s.sid,
       s.serial#,
       s.username,
       s.status,
       s.wait_class,
       s.event,
       ROUND(s.seconds_in_wait) AS seg_esperando,
       s.sql_id,
       s.blocking_session
  FROM v$session s
 WHERE s.type = 'USER'
   AND s.status = 'ACTIVE'
 ORDER BY s.seconds_in_wait DESC;
