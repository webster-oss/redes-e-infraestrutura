# Endereçamento IPv4 e sub-redes

Um endereço IPv4 possui 32 bits. A máscara separa a parte que identifica a rede da parte que identifica os hosts. A notação CIDR indica quantos bits pertencem à rede: em `192.168.1.0/24`, são 24 bits de rede e 8 bits de host.

## Exemplo: 192.168.1.0/24

- Máscara: `255.255.255.0`
- Endereço de rede: `192.168.1.0`
- Primeiro host utilizável: `192.168.1.1`
- Último host utilizável: `192.168.1.254`
- Broadcast: `192.168.1.255`
- Hosts utilizáveis: `2^8 - 2 = 254`

## Exemplo: dividindo uma rede /24 em quatro sub-redes /26

Cada /26 usa 2 bits adicionais para sub-rede e deixa 6 bits para hosts, totalizando 62 hosts utilizáveis por sub-rede.

| Sub-rede | Faixa utilizável | Broadcast |
| --- | --- | --- |
| `192.168.1.0/26` | `.1` até `.62` | `.63` |
| `192.168.1.64/26` | `.65` até `.126` | `.127` |
| `192.168.1.128/26` | `.129` até `.190` | `.191` |
| `192.168.1.192/26` | `.193` até `.254` | `.255` |

## Endereços privados

As faixas abaixo são reservadas para redes internas e não são roteadas diretamente na internet:

- `10.0.0.0/8`
- `172.16.0.0/12`
- `192.168.0.0/16`

## Ferramenta deste repositório

O script [`scripts/calculadora-subrede.py`](../scripts/calculadora-subrede.py) usa o módulo `ipaddress` do Python para calcular rede, broadcast, faixa de hosts e total de endereços utilizáveis:

```bash
python calculadora-subrede.py 192.168.1.10/26
```
