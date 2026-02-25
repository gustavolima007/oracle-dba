# 🗂️ Oracle Linux: pastas mais utilizadas por um DBA e o que significam

Abaixo estao as pastas mais usadas por um DBA no Oracle Linux, com uma descricao curta do papel de cada uma.

## 🖥️ Sistema e hardware
- /dev: dispositivos do sistema (discos, particoes, volumes, terminals).
- /proc: informacoes do kernel e processos em tempo real.
- /sys: informacoes e controles do kernel e dispositivos.
- /run: dados volateis de execucao (PID files, sockets).
- /etc: arquivos de configuracao do sistema e servicos.
- /var: dados variaveis (logs, spool, cache).
- /var/log: logs do sistema e servicos (syslog, messages, dnf, etc.).
- /tmp: arquivos temporarios (limpos com frequencia).
- /usr: binarios e bibliotecas de uso geral do sistema.
- /bin, /sbin: comandos essenciais do sistema.
- /lib, /lib64: bibliotecas essenciais.

## 👤 Usuarios e acesso
- /home: diretorios dos usuarios.
- /root: home do usuario root.
- /etc/passwd, /etc/group: definicoes de usuarios e grupos.
- /etc/ssh: configuracoes do SSH (acesso remoto).

## 💽 Armazenamento e montagem
- /mnt: ponto de montagem temporario.
- /media: midias removiveis (USB, CD/DVD).
- /etc/fstab: tabela de montagem de arquivos.

## 🛢️ Oracle e bancos de dados (padroes comuns)
- /u01, /u02, /u03...: pontos de montagem dedicados ao Oracle (software, dados, FRA, backups). Padrao comum em ambientes Oracle.
- /u01/app/oracle: base do Oracle Home e inventario, quando seguem padrao Oracle.
- /u01/app/oraInventory: inventario central de instalacoes Oracle.
- /u01/app/oracle/product: Oracle Home(s) (binarios e bibliotecas do banco).
- /u02/oradata: arquivos de dados do banco (datafiles, controlfiles, redo logs).
- /u03/fast_recovery_area (ou /u03/fra): area de recuperacao rapida (archivelogs, backups RMAN).
- /backup (ou /u04/backup): local de backups do banco (RMAN, dumps).
- /stage: area de staging para patches, instaladores e dumps.

## 🌐 Redes e servicos
- /etc/hosts: resolucao de nomes local.
- /etc/resolv.conf: DNS.
- /etc/sysconfig/network-scripts (ou /etc/NetworkManager): configuracao de rede.
- /etc/systemd: definicoes de servicos e unidades.

## 📈 Performance e diagnostico
- /var/tmp: temporarios que sobrevivem a reboot.
- /var/log/messages, /var/log/dmesg: logs gerais e de kernel.
- /proc/cpuinfo, /proc/meminfo: informacoes de CPU e memoria.

## 📝 Observacoes praticas
- Os caminhos /u01, /u02, /u03 variam conforme o padrao da empresa.
- Em ambientes ASM, discos podem aparecer em /dev/oracleasm ou /dev/mapper.
- Em ambientes com Oracle Grid Infrastructure, pode existir /u01/app/grid.
