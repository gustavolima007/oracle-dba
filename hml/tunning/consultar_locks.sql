-- Sessões com lock e sessões bloqueadas
SELECT
    s.sid,
    s.serial#,
    s.username,
    s.machine,
    s.program,
    l.type AS lock_type,
    l.id1,
    l.id2,
    l.lmode,
    l.request,
    l.block
FROM v$session s
JOIN v$lock l ON l.sid = s.sid
WHERE s.username IS NOT NULL
  AND (l.block = 1 OR l.request > 0)
ORDER BY l.block DESC, s.sid;

-- Quem bloqueia quem (cadeia de bloqueio)
SELECT
    w.waiting_session,
    w.holding_session,
    sw.username AS waiting_user,
    sh.username AS holding_user,
    sw.event AS waiting_event,
    sw.seconds_in_wait
FROM dba_waiters w
JOIN v$session sw ON sw.sid = w.waiting_session
JOIN v$session sh ON sh.sid = w.holding_session
ORDER BY sw.seconds_in_wait DESC;
