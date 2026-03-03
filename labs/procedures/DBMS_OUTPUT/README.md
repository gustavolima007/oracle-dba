# LAB: Stored Procedures com DBMS_OUTPUT

Esta pasta contém laboratórios práticos focados na criação de **Stored Procedures** que utilizam o pacote `DBMS_OUTPUT` para exibir resultados diretamente na tela (console) do cliente Oracle.

## Vantagem Principal

Facilita a vida da equipe de N1 ou Suporte. Você (DBA/Desenvolvedor) cria a procedure, dá o `GRANT EXECUTE` para eles, e eles apenas rodam o comando sem ver a complexidade do SQL e as regras de negócio por trás.

**Exemplo de Uso:**
> *"Lima, o fornecedor X está com erro no ObaHubb!"*

A equipe de suporte não precisa montar a query, basta executar:

```sql
exec check_supplier(X);
```

E o resultado formatado já sai na tela para análise.

---

### Laboratórios Disponíveis

* `lab1` - Criação de rotinas básicas e procedures sem parâmetros.
* `lab2` - Trabalhando com parâmetros de saída (`OUT`).
* `lab3` - Estruturas de controle de fluxo (`IF`, `LOOP` e `WHILE`).
* `lab4` - Utilização de cursores implícitos (`FOR LOOP`) para "printar" linhas de uma tabela.
* `lab5` - Referência dinâmica de tipos de coluna (`%TYPE`) e elaboração de parâmetros de filtro opcionais (`DEFAULT NULL`).
