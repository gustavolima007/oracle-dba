# Lab: Docker para DBAs Oracle

Sim, um DBA Senior **precisa** saber Docker! Ele é a ferramenta número 1 para agilidade em laboratórios e testes.

## 🐳 Por que usar Docker?

1.  **Agilidade**: Subir um banco Oracle 19c ou 23c em segundos, sem precisar instalar o SO e configurar o Oracle Linux do zero.
2.  **Isolamento**: Testar scripts destrutivos sem medo de quebrar sua VM principal.
3.  **Padronização**: Garantir que o ambiente de teste seja idêntico ao de outro desenvolvedor.
4.  **Versionamento**: Testar migrações mudando apenas a versão da imagem no arquivo de configuração.

## 🚀 Como começar?

O lugar mais comum para baixar imagens oficiais é o [Oracle Container Registry](https://container-registry.oracle.com/) ou o Docker Hub. Aqui vamos subir o **Oracle** e o **Grafana** juntos para um ambiente completo.

### Exemplo de `docker-compose.yml` (Oracle Free + Grafana):

```yaml
version: '3.8'
services:
  oracle:
    image: container-registry.oracle.com/database/free:latest
    container_name: oracle-db-lab
    ports:
      - "1521:1521"
    environment:
      - ORACLE_PWD=SuaSenhaForte123
    volumes:
      - ./opt/oracle/oradata:/opt/oracle/oradata

  grafana:
    image: grafana/grafana:latest
    container_name: grafana-lab
    ports:
      - "3000:3000"
    environment:
      - GF_INSTALL_PLUGINS=grafana-oracle-datasource
    depends_on:
      - oracle
```

## 🎯 Próximos Passos Sugeridos:
- [ ] Instalar Docker Desktop ou Docker Engine no Linux.
- [ ] Subir o stack (Oracle + Grafana) com `docker-compose up -d`.
- [ ] Acessar o Grafana em `localhost:3000` (admin/admin).
- [ ] Configurar o Datasource apontando para o container `oracle`.
- [ ] Explorar o `docker exec` para rodar SQL*Plus dentro do container.
