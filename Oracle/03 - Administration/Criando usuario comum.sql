-- ==================================================================================
-- Script para criar um usuário comum com acesso restrito
-- O usuário terá permissão apenas de logar no banco (CREATE SESSION)
-- e de acessar uma tabela específica (consinco.clientes).
-- ==================================================================================

-- 1. Cria o usuário e define a senha
-- Substitua 'novo_usuario' e 'senha_forte123' pelo nome e senha desejados
CREATE USER novo_usuario IDENTIFIED BY "senha_forte123";

-- 2. Permite que o usuário consiga abrir uma sessão (logar) no banco de dados
GRANT CREATE SESSION TO novo_usuario;

-- 3. Concede permissão de LEITURA apenas na tabela específica
GRANT SELECT ON consinco.clientes TO novo_usuario;

-- ==================================================================================
-- (OPCIONAL) Permissões de Escrita na tabela consinco.clientes
-- Descomente as linhas abaixo caso você queira que ele também consiga
-- inserir, atualizar ou deletar dados na tabela.
-- ==================================================================================

-- GRANT INSERT ON consinco.clientes TO novo_usuario;
-- GRANT UPDATE ON consinco.clientes TO novo_usuario;
-- GRANT DELETE ON consinco.clientes TO novo_usuario;

-- Ou para conceder TUDO (Select, Insert, Update, Delete) de uma só vez na tabela:
-- GRANT ALL PRIVILEGES ON consinco.clientes TO novo_usuario;

-- Exemplo prático de como o usuário buscaria esses dados:
-- SELECT * FROM consinco.clientes;
