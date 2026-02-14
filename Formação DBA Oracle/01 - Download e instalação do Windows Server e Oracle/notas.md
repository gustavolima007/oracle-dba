Dia 11/02/2026:

- Instalação do Windows Server 2022 no VM Box
- Configuração do Teclado ABNT2
- Desativação do Windows Defender Firewall
- Ativação de pasta compartilhada entre PC x Windows Server
- Anotação do IP



Dia 12/02/2026:

- Trocar IP:
    Para trcar IP, vá em Ethernet:
    
    ![alt text](alteracao_ip.png)




Dia 13/02/2026:

- Extração e Instalação do Oracle:

Dentro da VM, criar as pastas:
c:\app\administrator\product\21\dbhome_1

Copiar o arquivo compactado que baixou do site da oracle para download da VM

Dentro da vm, descompactar o arquivo ORACLETRIALENTERPRISESETUPWINDOWS.X64_213000_db_home
para dentro da pasta c:\app\administrator\product\21\dbhome_1 e depoIs 
clicar no programa setup.exe que estará na pasta 
c:\app\administrator\product\21\dbhome_1
para instalar o Oracle dentro da VM, como administrador.

![alt text](extração_oracle.png)


Dia 14/02/2026:

- Iniciando a instação:

Feito instalação do Oracle no Windows Server 2022. 

Após finalizar, foi verificado o Listener: 

``` sqlplus
lsnrctl status
```


- Conexão local: 

``` sqlplus
sqlplus / as sysdba
```


- Mostra as PDBs:

```sqlplus
show pdbs;
```

- Verificar se o banco esta aberto:

```sqlplus
select status from v$instance;
```

Desligar o banco e Oracle

- Para desligar o banco, antes de desligar a VM:

``` sqlplus
shutdown immediate;
```
🔬 Validação nível DBA ap´so liigar servidor


```sqlplus
select startup_time from v$instance;
```

Você vai ver o horário exato em que o banco subiu após o boot do Windows.
Isso confirma que não foi você quem iniciou manualmente.

Depois:

```sqlplus
show pdbs;
```
