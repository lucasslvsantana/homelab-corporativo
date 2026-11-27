# Script de provisionamento de Fila de Impressão e Validação DNS
# Domínio: CORP | Servidor: DC-CORPORATIVO

# 1. Garantir driver nativo e criar porta local
Add-PrinterDriver -Name "Generic / Text Only" -ErrorAction SilentlyContinue
Add-PrinterPort -Name "PORTA_LAB_IMP" -ErrorAction SilentlyContinue

# 2. Criar e compartilhar impressora em rede
Add-Printer -Name "IMP-CORPORATIVA-01" `
            -DriverName "Generic / Text Only" `
            -PortName "PORTA_LAB_IMP" `
            -Shared `
            -ShareName "IMP-CORPORATIVA-01"

Write-Output "=== IMPRESSORAS COMPARTILHADAS ==="
Get-Printer | Select-Object Name, Shared, ShareName, DriverName

Write-Output "=== ZONAS DNS ATIVAS ==="
Get-DnsServerZone | Select-Object ZoneName, ZoneType, IsDsIntegrated
