# Modelo OSI e pilha TCP/IP

O modelo OSI organiza a comunicação em rede em sete camadas. Ele ajuda a localizar onde um problema está: cabo desconectado, endereço IP incorreto e falha de DNS são problemas de camadas diferentes e pedem testes diferentes.

| Camada OSI | Função | Exemplos |
| --- | --- | --- |
| 7. Aplicação | Serviços usados pelo usuário | HTTP, DNS, DHCP, SMTP |
| 6. Apresentação | Formato, compressão e criptografia | TLS, UTF-8, JPEG |
| 5. Sessão | Abertura e controle de sessões | RPC, NetBIOS |
| 4. Transporte | Entrega entre processos | TCP, UDP, portas |
| 3. Rede | Endereçamento lógico e roteamento | IPv4, IPv6, ICMP |
| 2. Enlace | Comunicação na rede local | Ethernet, Wi-Fi, MAC |
| 1. Física | Sinais e meios de transmissão | Cabo, fibra, rádio |

## TCP/IP na prática

A pilha TCP/IP agrupa essas funções em quatro camadas: aplicação, transporte, internet e acesso à rede.

- **TCP** prioriza entrega confiável e ordenada. É usado, por exemplo, em navegação web e transferência de arquivos.
- **UDP** envia datagramas sem estabelecer conexão. É comum em DNS, streaming e jogos, em que baixa latência importa mais que retransmissão.
- **IP** identifica origem e destino e permite que pacotes atravessem redes diferentes por meio de roteadores.
- **Portas** identificam o serviço dentro do equipamento. Exemplos: 53/DNS, 80/HTTP, 443/HTTPS e 3389/RDP.

## Usando as camadas no diagnóstico

1. **Física/enlace:** o cabo ou Wi-Fi está conectado? Há link e endereço MAC?
2. **Rede:** o equipamento recebeu IP, máscara e gateway válidos?
3. **Transporte:** a porta do serviço responde?
4. **Aplicação:** o nome resolve no DNS e a aplicação retorna o esperado?

Começar pelas camadas inferiores evita trocar configurações da aplicação quando o problema real é, por exemplo, ausência de gateway.
