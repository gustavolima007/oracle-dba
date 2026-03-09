-- Backup simples da tabela CLIENTES
-- Cria uma nova tabela com timestamp no nome:
-- Exemplo: CLIENTES_BKP_20260306_153000

SET SERVEROUTPUT ON;

DECLARE
    v_nome_backup VARCHAR2(30);
BEGIN
    v_nome_backup := 'CLIENTES_BKP_' || TO_CHAR(SYSDATE, 'YYYYMMDD_HH24MISS');

    EXECUTE IMMEDIATE
        'CREATE TABLE ' || v_nome_backup || ' AS SELECT * FROM CLIENTES';

    DBMS_OUTPUT.PUT_LINE('Backup criado com sucesso: ' || v_nome_backup);
    DBMS_OUTPUT.PUT_LINE('Restore exemplo:');
    DBMS_OUTPUT.PUT_LINE('TRUNCATE TABLE CLIENTES;');
    DBMS_OUTPUT.PUT_LINE('INSERT INTO CLIENTES SELECT * FROM ' || v_nome_backup || ';');
    DBMS_OUTPUT.PUT_LINE('COMMIT;');
END;
/
