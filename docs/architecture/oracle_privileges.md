# 🔐 Roles e Privilégios: Quem pode o quê?

No Oracle, o controle de acesso é baseado no Princípio do Menor Privilégio, garantindo que usuários tenham apenas o acesso necessário para suas funções.

---

## 🏗️ Privilégios de Sistema vs. Objeto

### 1. Privilégio de Sistema (Geral)
Concede permissões amplas em todo o banco ou container.
```sql
GRANT SELECT ANY TABLE TO "USUARIO_AUDITOR";
```
> [!CAUTION]
> O `SELECT ANY TABLE` permite ler qualquer tabela de qualquer schema. Use com extrema cautela, apenas para perfis de auditoria ou monitoramento global.

### 2. Privilégio de Objeto (Específico)
Concede permissão em um objeto (tabela, view, sequence) específico de um schema.
```sql
GRANT SELECT ON RH.FUNCIONARIOS TO "JOAO_SILVA";
```
Aqui, o usuário `JOAO_SILVA` consegue ver apenas a tabela especificada, e nada mais do schema `RH`.

---

## 💡 O "Pulo do Gato" no Update/Delete

Para alterar um dado, o Oracle precisa primeiro localizá-lo.
- **Regra:** Um usuário não consegue executar um `UPDATE` ou `DELETE` se não tiver também o privilégio de `SELECT` na mesma tabela.

---

## 🌍 Roles (Papéis)
As Roles são coleções de privilégios que facilitam a gestão. Em vez de dar 50 privilégios para cada novo funcionário, você cria uma Role e a concede ao usuário.

### Comandos Comuns:
```sql
GRANT CONNECT TO usuario;              -- Permite apenas a conexão.
GRANT ALL PRIVILEGES TO usuario;       -- ⚠️ "Chaves do Castelo" (evite em produção).
REVOKE SELECT ANY TABLE FROM usuario;  -- Remove um privilégio específico.
```

---

## 📍 Dica de Especialista
Para aplicações, evite criar objetos em schemas de pessoas físicas. Use **Schemas de Aplicação** (ex: `APP_VENDAS`, `ERP_CORP`). Isso garante que, se um funcionário sair da empresa, os objetos do sistema não precisem ser migrados.
