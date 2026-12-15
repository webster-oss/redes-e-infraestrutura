# Laboratório: Windows Server com AD, DNS e DHCP

Roteiro de estudo para montar um domínio pequeno em máquinas virtuais isoladas.

## Ambiente sugerido

| Máquina | Função | Endereço sugerido |
| --- | --- | --- |
| `SRV-DC01` | Windows Server, AD DS, DNS e DHCP | `192.168.56.10/24` |
| `PC-CLIENTE01` | Cliente Windows para ingresso no domínio | Via DHCP |

Use uma rede virtual **host-only** ou interna, sem exposição direta à internet. Faça snapshot das máquinas antes de promover o controlador de domínio.

## Etapas

1. Instalar o Windows Server na VM e definir nome e IP fixo.
2. Instalar a função **Active Directory Domain Services**.
3. Promover o servidor a controlador de um novo domínio de laboratório, por exemplo `lab.local`.
4. Confirmar a criação das zonas DNS e testar a resolução do nome do servidor.
5. Instalar e autorizar o serviço **DHCP**.
6. Criar um escopo, por exemplo `192.168.56.100` a `192.168.56.150`, entregando gateway e DNS do laboratório.
7. Criar uma unidade organizacional, um grupo e um usuário de teste.
8. Ingressar o cliente no domínio e validar login, DNS e recebimento de IP.
9. Criar uma GPO simples, como uma política de senha do laboratório, e verificar sua aplicação com `gpresult /r`.

## Validações

```powershell
ipconfig /all
Resolve-DnsName SRV-DC01.lab.local
Test-Connection SRV-DC01
nltest /dsgetdc:lab.local
```

## O que registrar ao final

- Prints ou exportações das configurações principais
- Erros encontrados e como foram resolvidos
- Diferença entre IP fixo do servidor e endereços entregues aos clientes
- Como DNS e AD dependem um do outro para localizar serviços do domínio
