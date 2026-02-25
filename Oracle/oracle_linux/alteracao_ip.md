# 🧭 Oracle Linux - Alteracao de IP (nmcli)

## 🔧 Comandos para alterar o IP

```bash
nmcli con mod enp0s3 ipv4.method manual
nmcli con mod enp0s3 ipv4.addresses 192.168.1.188/24
nmcli connection reload
nmcli con down enp0s3
```

## ⚠️ Observacao (PuTTY)

Se estiver conectado via PuTTY, a conexao cai apos derrubar a interface (`nmcli con down enp0s3`).

## 🖥️ Subir a interface pelo terminal da VM

Confira se a interface ficou sem IP:

```bash
ip a
```

Suba a configuracao:

```bash
nmcli con up enp0s3
ip a
```

## 🔌 Reconectar no PuTTY

Altere a conexao para o novo IP:

```text
192.168.1.188
```


## ✅ Validacoes

No Oracle Linux:

```bash
ip a
```

No Windows (maquina local):

```bash
ping 192.168.1.188
```
