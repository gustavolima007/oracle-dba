# PL/SQL na prática — meu resumo

PL/SQL é onde o DBA deixa de só administrar e começa a resolver problema dentro do banco. Resumo do que uso e das armadilhas que já vi.

## Blocos e objetos

- **Procedure**: executa ação, pode ter parâmetros `IN`, `OUT` e `IN OUT`.
- **Function**: retorna um valor; cuidado para não esconder efeito colateral dentro dela (function chamada em `SELECT` que faz `UPDATE` é receita de `ORA-14551` e de dor de cabeça).
- **Package**: agrupa procedures/functions relacionadas, com spec (interface) separada do body. É o jeito certo de organizar código PL/SQL que vai viver anos: muda o body sem recompilar quem depende da spec.
- **Trigger**: dispara em evento de tabela/view. Uso com moderação — trigger escondida é a primeira suspeita quando um `UPDATE` simples fica lento ou grava dado que ninguém pediu.

## O que mais importa em performance

1. **Evitar troca de contexto SQL ↔ PL/SQL linha a linha.** Loop com `SELECT`/`UPDATE` dentro, um por linha, é o erro clássico. Prefiro SQL puro quando dá; quando não dá, `BULK COLLECT` + `FORALL`.
2. **`BULK COLLECT` com `LIMIT`** (ex.: 1000 linhas por vez) para não estourar memória da sessão com coleção gigante.
3. **`FORALL` com `SAVE EXCEPTIONS`** para processar lote e tratar só as linhas que falharam, sem perder o lote inteiro.
4. **Bind variables sempre.** SQL dinâmico montado com concatenação de literal enche a shared pool de cursores parecidos e ainda abre porta para SQL injection. `EXECUTE IMMEDIATE ... USING`.
5. **Não fazer `COMMIT` dentro de loop** sem motivo: quebra a atomicidade, pode gerar `ORA-01555` (snapshot too old) em quem está lendo e transforma um erro recuperável em dado pela metade.

## Tratamento de erro

- `EXCEPTION WHEN OTHERS THEN` sem relançar o erro é esconder sujeira embaixo do tapete. Se capturar, registro `SQLCODE`/`SQLERRM` e uso `RAISE` ou `RAISE_APPLICATION_ERROR` com código na faixa -20000 a -20999.
- Erro de negócio merece código próprio e mensagem clara; erro inesperado merece log com contexto (parâmetros de entrada), não só a mensagem do Oracle.

## Escrita segura (regra que não negocio)

Antes de qualquer `UPDATE`/`DELETE` em produção:

1. `SELECT COUNT(*)` com exatamente o mesmo `WHERE`.
2. Amostra das linhas que serão afetadas.
3. Declaro quantas linhas espero afetar — se o número real fugir disso, paro e investigo.
4. Transação controlada, commit só depois de conferir.

`UPDATE` sem `WHERE` não roda. Ponto.

## Consultas úteis

```sql
-- Objetos inválidos do schema
SELECT object_name, object_type, status
FROM user_objects
WHERE status = 'INVALID';

-- Dependências de um objeto (quem quebra se eu alterar?)
SELECT name, type, referenced_name, referenced_type
FROM user_dependencies
WHERE referenced_name = 'NOME_DO_OBJETO';

-- Erros da última compilação
SELECT line, position, text FROM user_errors ORDER BY sequence;
```
