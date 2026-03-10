INSERT INTO PRODUCT (
    ID,
    PRODUCTNAME,
    SUPPLIERID,
    UNITPRICE,
    PACKAGE,
    ISDISCONTINUED
)
VALUES (
    202,                   -- Valor para ID
    'Produto A',         -- Valor para PRODUCTNAME
    1,                 -- Valor para SUPPLIERID
    19.99,               -- Valor para UNITPRICE
    'Pacote A',          -- Valor para PACKAGE
    0                    -- Valor para ISDISCONTINUED (0 ou 1)
);


DELETE FROM PRODUCT WHERE ID = 201;

---> Consultar:

SELECT * FROM produto_auditoria;
SELECT * FROM Product;
