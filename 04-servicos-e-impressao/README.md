# 04 - Serviços de Rede (DNS) e Servidor de Impressão

Configuração e validação de serviços essenciais de infraestrutura no Controlador de Domínio `DC-CORPORATIVO` via PowerShell.

## Serviços Implementados

1. **Resolução de Nomes (DNS Server)**
   * Zona direta integrada ao Active Directory (`corp...`) responsável pela localização de serviços (`SRV records`) e resolução de nomes dos hosts internos.
   * Validação das zonas ativas e tipo de integração via módulo `DnsServer`.

2. **Servidor de Impressão (`Print Services`)**
   * Provisionamento da fila de impressão corporativa **`IMP-CORPORATIVA-01`** utilizando driver nativo (`Generic / Text Only`) e porta local dedicada (`PORTA_LAB_IMP`).
   * Compartilhamento ativo em rede (`\\DC-CORPORATIVO\IMP-CORPORATIVA-01`) para centralização de gerenciamento e controle de acesso.

## Comandos Executados (PowerShell)

```powershell
# Criar porta local e fila de impressão compartilhada no servidor
Add-PrinterPort -Name "PORTA_LAB_IMP"
Add-Printer -Name "IMP-CORPORATIVA-01" -DriverName "Generic / Text Only" -PortName "PORTA_LAB_IMP" -Shared -ShareName "IMP-CORPORATIVA-01"

# Validar serviço DNS e zonas ativas
Get-DnsServerZone
