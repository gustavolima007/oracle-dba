-- 🏗️ 1. Criar Tablespace Limitada para Testes de Espaço
CREATE TABLESPACE tbs_chaos DATAFILE 'tbs_chaos01.dbf' SIZE 10M AUTOEXTEND OFF;

-- 👤 2. Criar Usuário do Lab
CREATE USER lab_kaggle IDENTIFIED BY oracle DEFAULT TABLESPACE tbs_chaos;
GRANT CONNECT, RESOURCE, UNLIMITED TABLESPACE TO lab_kaggle;

-- 📝 3. Estrutura da Tabela (Baseada em Vendas)
CREATE TABLE lab_kaggle.sales_data (
    order_id NUMBER,
    product_name VARCHAR2(100),
    quantity NUMBER,
    price NUMBER,
    order_date DATE,
    customer_name VARCHAR2(100)
);

-- 📥 4. Dica de Carga Massiva (Explodindo os dados)
-- INSERT INTO lab_kaggle.sales_data SELECT * FROM lab_kaggle.sales_data; (Repetir até encher)
