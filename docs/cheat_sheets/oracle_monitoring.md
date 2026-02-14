# 🔍 Guia de Monitoramento: Raio-X do Banco

Estes comandos utilizam as visões de sistema para fornecer uma visão detalhada do estado do servidor e dos containers.

---

## 🆔 Identidade da Sessão e Container
Útil para confirmar em qual "nível" (CDB ou PDB) você está operando.

```sql
SELECT con_id, dbid, name FROM v$containers WHERE con_id = 1;
```
> [!NOTE]
> O `con_id = 1` é sempre o **CDB$ROOT** (o container raiz).

---

## 💓 Saúde da Instância
Verifica se o banco está pronto para receber conexões.

```sql
SELECT STATUS FROM v$instance;
```
- **OPEN:** Banco aberto e pronto para uso.
- **MOUNTED:** Arquivos de controle lidos, mas o banco ainda não está disponível para usuários (comum em manutenção ou backup).

---

## 📖 Modo de Operação
Verifica as permissões de escrita no banco de dados.

```sql
SELECT OPEN_MODE FROM v$DATABASE;
```
- **READ WRITE:** Produção normal.
- **READ ONLY:** Apenas consulta (comum em bancos de standby ou no `PDB$SEED`).

---

## ✅ Verificação de Parâmetros de Criação
Verifica se os caminhos de armazenamento estão configurados corretamente.

```sql
show parameter create
```
Este comando lista configurações como o `db_create_file_dest`, garantindo que novos arquivos serão criados no diretório esperado.
