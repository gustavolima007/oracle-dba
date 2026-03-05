# 🌐 Configuração de IP Estático - Windows Server 2022

Este guia detalha como configurar um endereço IP estático no Windows Server 2022, essencial para servidores de banco de dados Oracle.

## 1. Via Interface Gráfica (Settings)
1. Abra o menu **Iniciar** > **Configurações** (ícone de engrenagem).
2. Vá em **Rede e Internet** > **Ethernet**.
3. Clique na sua conexão ativa.
4. Em **Atribuição de IP**, clique em **Editar**.
5. Mude para **Manual**, ative o **IPv4** e preencha os campos (IP, Máscara, Gateway e DNS).

## 2. Via Painel de Controle (ncpa.cpl)
1. Pressione `Win + R`, digite `ncpa.cpl` e pressione **Enter**.
2. Clique com o botão direito no adaptador e selecione **Propriedades**.
3. Selecione **Protocolo IP Versão 4 (TCP/IPv4)** > **Propriedades**.
4. Selecione **Usar o seguinte endereço IP** e insira as configurações.

## 3. Via PowerShell
Para configurar rapidamente ou em ambientes Server Core:

```powershell
# Listar interfaces para identificar o nome (ex: "Ethernet")
Get-NetIPConfiguration

# Configurar IP, Máscara e Gateway
New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 192.168.1.10 -PrefixLength 24 -DefaultGateway 192.168.1.1

# Configurar Servidores DNS
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses ("8.8.8.8","8.8.4.4")
```

---
*Nota: Certifique-se de que o IP escolhido não esteja em conflito com outros dispositivos na rede.*
