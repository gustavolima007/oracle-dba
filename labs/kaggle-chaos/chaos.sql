-- 🔥 DESAFIO 1: O Gargalo de Performance
-- Query lenta (Full Table Scan em milhões de linhas)
SELECT product_name, SUM(quantity) FROM lab_kaggle.sales_data GROUP BY product_name;

-- 🧱 DESAFIO 2: O Fim do Espaço
-- Executar até receber ORA-01653
BEGIN
  FOR i IN 1..100 LOOP
    INSERT INTO lab_kaggle.sales_data SELECT * FROM lab_kaggle.sales_data;
    COMMIT;
  END LOOP;
END;
/

-- 🔄 DESAFIO 3: O Estouro da UNDO
-- Transação gigante sem commit para gerar ORA-30036
UPDATE lab_kaggle.sales_data SET quantity = quantity + 1;
