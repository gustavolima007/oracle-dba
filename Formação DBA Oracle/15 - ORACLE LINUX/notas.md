# 15 - ORACLE LINUX

## Acesso SSH com root (lembrete)

Editar configuração do SSH:

```bash
sudo nano /etc/ssh/sshd_config
```

Adicionar/ajustar a linha:

```bash
PermitRootLogin yes
```

Salvar e sair no `nano`: `Ctrl + X` (confirmar e salvar quando pedir).

Reiniciar o serviço SSH:

```bash
sudo systemctl restart sshd
```

## Alteração de IP (Oracle Linux)

Comandos para alterar o IP:

```bash
nmcli con mod enp0s3 ipv4.method manual
nmcli con mod enp0s3 ipv4.addresses 192.168.1.188/24
nmcli connection reload
nmcli con down enp0s3
```

Observação: se estiver conectado via PuTTY, a conexão cai após derrubar a interface.

Suba a interface pelo terminal da VM. Antes, confira que a interface está sem IP:

```bash
ip a
```

Suba a configuração:

```bash
nmcli con up enp0s3
ip a
```

Depois, abra o PuTTY novamente e altere a conexão para o novo IP:

```text
192.168.1.188
```

Conecte com:

```text
root
linux123
```

Valide no Linux:

```bash
ip a
```

Valide no Windows (máquina local):

```bash
ping 192.168.1.188
```
