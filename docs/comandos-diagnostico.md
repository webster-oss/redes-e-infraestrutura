# Comandos de diagnóstico de rede

Sequência prática para investigar falta de conectividade. A ideia é testar uma camada por vez, do equipamento local até o serviço remoto.

## 1. Verificar a configuração IP

**Windows (PowerShell ou CMD):**

```powershell
ipconfig /all
Get-NetIPConfiguration
```

**Linux:**

```bash
ip address
ip route
```

Confira endereço IP, máscara, gateway padrão e servidores DNS. Um endereço iniciado por `169.254` no Windows geralmente indica que o cliente não conseguiu obter configuração do DHCP.

## 2. Testar a rede local e o gateway

```powershell
ping 127.0.0.1
ping <gateway>
```

Se o gateway não responde, investigue cabo, Wi-Fi, VLAN, switch e configuração IP antes de testar a internet.

## 3. Testar saída e DNS separadamente

```powershell
ping 1.1.1.1
Resolve-DnsName exemplo.com
nslookup exemplo.com
```

- IP externo responde, mas o nome não resolve: provável problema de DNS.
- Nenhum dos dois responde: investigue gateway, roteador, NAT e link do provedor.

## 4. Descobrir onde o caminho para

```powershell
tracert exemplo.com      # Windows
traceroute exemplo.com   # Linux
```

## 5. Verificar conexões e portas locais

```powershell
Get-NetTCPConnection -State Listen
netstat -ano
```

No Linux:

```bash
ss -tulpn
```

## 6. Renovar configuração DHCP no Windows

```powershell
ipconfig /release
ipconfig /renew
ipconfig /flushdns
```

Use a renovação com cuidado em acesso remoto: liberar o endereço IP pode derrubar a própria sessão.
