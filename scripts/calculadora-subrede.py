"""Calculadora simples de sub-redes IPv4.

Uso:
    python calculadora-subrede.py 192.168.1.10/26
"""

import ipaddress
import sys


def descrever_rede(texto: str) -> None:
    interface = ipaddress.ip_interface(texto)
    rede = interface.network

    if not isinstance(rede, ipaddress.IPv4Network):
        raise ValueError("Informe uma rede IPv4, por exemplo 192.168.1.10/26")

    hosts = list(rede.hosts())
    print(f"Endereço informado : {interface.ip}")
    print(f"Rede               : {rede.network_address}/{rede.prefixlen}")
    print(f"Máscara            : {rede.netmask}")
    print(f"Broadcast          : {rede.broadcast_address}")
    if hosts:
        print(f"Faixa de hosts     : {hosts[0]} até {hosts[-1]}")
        print(f"Hosts utilizáveis  : {len(hosts)}")
    else:
        print("Hosts utilizáveis  : 0 (rede /31 ou /32)")
    print(f"Endereço privado   : {'sim' if rede.is_private else 'não'}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(__doc__.strip())
        raise SystemExit(1)

    try:
        descrever_rede(sys.argv[1])
    except ValueError as erro:
        print(f"Entrada inválida: {erro}")
        raise SystemExit(1) from erro
