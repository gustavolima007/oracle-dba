# Modelagem de dados — meu resumo

Modelagem boa é o tuning mais barato que existe: query lenta muitas vezes nasce de tabela mal desenhada, não de falta de índice.

## Modelo lógico x físico

- **Lógico**: entidades, atributos e relacionamentos, sem pensar em banco. É onde se decide o que o dado significa.
- **Físico**: como isso vira tabela no Oracle — tipos, constraints, índices, tablespace, particionamento. Decisão física errada cobra juros em toda query.

## Normalização sem fanatismo

- 1FN: sem grupo repetido nem lista dentro de coluna. Coluna com "1,2,3" é dívida: toda consulta vira parsing.
- 2FN/3FN: atributo depende da chave inteira e só da chave. Dado repetido em várias linhas é dado que um dia vai divergir.
- Desnormalizar só com motivo medido (relatório pesado, leitura muito maior que escrita) e sabendo quem mantém a cópia consistente. Desnormalização por preguiça vira inconsistência.

## Chaves e constraints

- **Primary key** em toda tabela. Tabela sem PK é tabela onde duplicidade entra sem pedir licença.
- **Foreign key** de verdade, não só "no código da aplicação". FK também ajuda o otimizador a entender o relacionamento.
- **Check constraints** para regra que nunca pode ser violada (status válido, valor positivo, data fim >= data início).
- `NOT NULL` onde o dado é obrigatório. Coluna nullable "por via das dúvidas" complica toda query e toda regra.
- Cuidado com `NOT IN` em subquery que pode retornar `NULL`: o resultado vem vazio e ninguém entende por quê. Prefiro `NOT EXISTS`.

## Tipos de dados

- `VARCHAR2` para texto, `NUMBER` para número, `DATE`/`TIMESTAMP` para data. Guardar data como texto é pedir problema de ordenação, comparação e índice.
- Tamanho de coluna com folga razoável, não `VARCHAR2(4000)` em tudo: coluna larga demais esconde erro de entrada e infla índice.
- Dinheiro em `NUMBER(12,2)`, nunca float binário.

## Índices nascem da modelagem

- Índice para FK que entra em join ou delete na tabela pai — sem ele, delete no pai trava a filha com lock de tabela.
- Ordem das colunas do índice composto segue o padrão de filtro das queries reais, não a ordem da tabela.
- Índice não é grátis: cada um cobra em `INSERT`/`UPDATE`/`DELETE`. Tabela de escrita pesada com 15 índices é um problema de modelagem, não de tuning.

## Particionamento

Faz sentido quando a tabela é grande, tem padrão claro de acesso por faixa (data, por exemplo) e retenção que permite descartar partição antiga em vez de `DELETE` gigante. Particionar tabela pequena só adiciona complexidade.

## Armadilhas que já vi

- Tabela "genérica" com colunas `campo1...campo50` para não criar tabela nova.
- Status como texto livre sem constraint: 'ATIVO', 'Ativo' e 'ativo ' convivendo.
- Histórico apagado com `DELETE` em vez de arquivado — depois ninguém audita nada.
- Join duplicando linha porque a relação era 1:N e a query tratou como 1:1. Antes de somar, confira a cardinalidade: `COUNT` antes e depois do join.
