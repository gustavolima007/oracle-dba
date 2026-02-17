# 👥 Gestão de Usuários e Privilégios no Oracle

Este guia detalha a criação de usuários, conceitos de schema e a gestão de permissões. A documentação foi separada por casos de uso para facilitar a consulta.

---

## 📂 User vs. Schema: A Diferença Crucial

No Oracle, os conceitos de usuário e schema são interligados mas distintos:
- **User:** É o ID de login, a identidade que se autentica no banco. 🔑
- **Schema:** É o conjunto de objetos (tabelas, views, procedures) que pertencem a um usuário. 📦

> [!IMPORTANT]
> **Regra de Ouro:** Ao criar um usuário (`CREATE USER FINANCE...`), o Oracle cria automaticamente um Schema vazio com o mesmo nome para ele.

---

## 🚀 Tipos de Usuários e Criação

Selecione o guia específico baseado na necessidade:

### 1. [🌍 Administrador CDB (Common User)](./users/create_cdb_admin.md)
Usuário global que existe em todos os containers. Ideal para DBAs e monitoramento central.

### 2. [📍 Usuário de PDB (Acesso Total)](./users/create_pdb_user.md)
Usuário local em um PDB específico com permissão para criar tabelas e gerenciar sua própria aplicação.

### 3. [🛡️ Usuário Restrito (Leitura Local)](./users/create_restricted_user.md)
Usuário com acesso limitado apenas a tabelas específicas de outro schema. Ideal para BI e integrações.

---

## 📝 Resumo de Conceitos Rápidos

- **CDB Root:** Container pai onde criamos usuários com `C##`.
- **PDB:** Banco de dados plugável para aplicações.
- **Quota:** Limite de espaço que um usuário pode usar em um Tablespace.
- **Grant:** Comando usado para dar permissões.

---
[⬅️ Voltar para Documentação](../../README.md)
