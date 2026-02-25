# 🐧 Monitoramento de Sistema (Oracle Linux) - Guia DBA

Este guia contém os comandos essenciais de Linux para um DBA (Oracle, MongoDB, PostgreSQL) monitorar e diagnosticar problemas de performance no servidor.

---

## ⚙️ 1. Processos e CPU (Nativos)
Se o `htop` não está disponível, estes são seus substitutos imediatos:

*   **`top -c`**: Mostra o comando completo. Ajuda a diferenciar qual instância ou processo (oracle, mongod, postgres) está consumindo recurso.
    > **Dica**: Aperte `1` para ver a carga por CPU individual (essencial para detectar processos "single-threaded" travados).
*   **`ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -20`**: Lista os 20 processos que mais consomem CPU no momento.
*   **`uptime`**: Verifique o *load average*. Se os números forem maiores que a quantidade de CPUs do servidor, o banco está sofrendo com fila de espera.
*   **`mpstat -P ALL 1`** (DBA Spec): Mostra o uso de processador de forma detalhada por núcleo. Ajuda a identificar se o SO está gastando muito tempo em `iowait`.

---

## 🧠 2. Diagnóstico de Memória e Swap
Vital para garantir que a SGA do Oracle ou o cache do MongoDB não estão sendo "empurrados" para o disco.

*   **`free -h`**: Verifique a coluna `available`. Se o Swap estiver sendo usado (`used > 0`), você tem um problema de pressão de memória.
*   **`vmstat 1 5`**: Fornece uma visão rápida de memória, swap e interrupções de CPU.
    > **Foque nas colunas `si` (swap in) e `so` (swap out)**. Se houver valores aqui, o SO está paginando ativamente.
*   **`cat /proc/meminfo | grep -i huge`** (DBA Spec): Essencial para garantir que o Oracle está utilizando **HugePages**, o que evita sobrecarga no gerenciamento de memória.

---

## 💾 3. Investigação de I/O (Onde o DBA mora)
O storage é geralmente o maior gargalo. O pacote `sysstat` deve estar instalado.

*   **`iostat -mxy 1`**:
    *   **`%util`**: Indica quão ocupado o disco está.
    *   **`await`**: Se estiver acima de 10-15ms, o storage está lento para as escritas/leituras do banco.
*   **`df -h`**: Checa se os pontos de montagem (`/u01`, `/data`, `/logs`) estão cheios.
*   **`lsof -p <PID>`** (DBA Spec): Lista todos os arquivos abertos por um processo. Útil para descobrir quais arquivos de dados ou logs o processo está manipulando.

---

## 🌐 4. Rede e Portas (Conectividade)
Fundamental para Troubleshooting de conexões remotas e Listeners.

*   **`ss -tunlp`**: Substitui o antigo `netstat`. Mostra qual processo está ouvindo em qual porta (Ex: 1521 Oracle, 27017 Mongo, 5432 Postgres).
*   **`ip -c a`**: Mostra os IPs das interfaces com cores para leitura rápida.
*   **`netstat -rn`**: Mostra a tabela de roteamento do kernel, útil para diagnosticar problemas de gateway ou rotas estáticas.

---

## 🧾 5. Logs e Auditoria do Sistema
*   **`dmesg -T | tail -n 50`**: Mensagens do kernel. Procure por "Out of Memory" (OOM Killer), que pode ter matado um processo do banco.
*   **`journalctl -u oracle-ohasd.service`**: Para ver logs específicos do serviço no systemd (ou substitua pelo nome do seu serviço).
*   **`tail -f /var/log/messages`**: Log geral do sistema para monitorar erros de hardware ou mount points em tempo real.

---

## 🏆 6. Análise Histórica (DBA Gold)
*   **`sar -u -f /var/log/sa/saDD`**: Permite olhar o consumo de CPU de dias anteriores (substitua DD pelo dia do mês).
*   **`sar -r`**: Histórico de consumo de memória.
*   **`sar -d`**: Histórico de latência de disco.

---

> [!IMPORTANT]
> Um DBA Spec não olha apenas o banco, mas entende como o Sistema Operacional sustenta a aplicação. Sempre correlacione picos de latência no banco com métricas de `iowait` e `await` no Linux.
