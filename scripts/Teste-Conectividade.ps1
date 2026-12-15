<#
.SYNOPSIS
    Executa testes básicos de conectividade e resolução DNS.

.DESCRIPTION
    Testa o gateway informado (ou detectado), um endereço IP externo e a
    resolução de um nome. Serve como ponto de partida para diagnóstico,
    separando problemas de rede local, saída para a internet e DNS.

.EXAMPLE
    .\Teste-Conectividade.ps1
    .\Teste-Conectividade.ps1 -Gateway 192.168.1.1 -Nome exemplo.com
#>
[CmdletBinding()]
param(
    [string]$Gateway,
    [string]$IpExterno = '1.1.1.1',
    [string]$Nome = 'exemplo.com'
)

if (-not $Gateway) {
    $Gateway = Get-NetRoute -DestinationPrefix '0.0.0.0/0' |
        Sort-Object RouteMetric |
        Select-Object -First 1 -ExpandProperty NextHop
}

function Testar-Alvo {
    param([string]$Descricao, [string]$Alvo)

    if (-not $Alvo) {
        Write-Host "[?] $Descricao - alvo não identificado" -ForegroundColor Yellow
        return
    }

    $ok = Test-Connection -ComputerName $Alvo -Count 2 -Quiet
    if ($ok) {
        Write-Host "[OK] $Descricao ($Alvo)" -ForegroundColor Green
    } else {
        Write-Host "[FALHA] $Descricao ($Alvo)" -ForegroundColor Red
    }
}

Write-Host '=== Diagnóstico básico de conectividade ==='
Testar-Alvo 'Loopback' '127.0.0.1'
Testar-Alvo 'Gateway padrão' $Gateway
Testar-Alvo 'IP externo' $IpExterno

try {
    $resultado = Resolve-DnsName -Name $Nome -ErrorAction Stop |
        Select-Object -First 1
    Write-Host "[OK] DNS resolveu $Nome -> $($resultado.IPAddress)" -ForegroundColor Green
} catch {
    Write-Host "[FALHA] DNS não resolveu $Nome" -ForegroundColor Red
}
