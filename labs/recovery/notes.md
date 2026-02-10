# 📝 Notas de Estudo: Recovery de Datafile

- **Archivelog:** Sem o modo archivelog, o recovery ficaria limitado ao momento do último backup full (perdendo dados recentes).
- **Online vs Offline:** Se for uma tablespace não-SYSTEM, podemos deixar o resto do banco online enquanto recuperamos apenas o arquivo afetado.
- **RMAN Catalog:** Sempre verifique se o catálogo (ou controlfile) está atualizado.
