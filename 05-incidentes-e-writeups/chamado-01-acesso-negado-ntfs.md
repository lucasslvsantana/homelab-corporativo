# Chamado #01 — Acesso Negado à Pasta Compartilhada do Setor

* **Solicitante:** Carlos Souza (`carlos.souza` — Setor Financeiro)
* **Prioridade:** Média | **Nível:** Suporte N2

## Sintoma
O colaborador relata que consegue navegar até `\\DC-CORPORATIVO\Compartilhado`, mas recebe erro de *"Acesso Negado"* ao tentar abrir a subpasta `Financeiro`.

## Diagnóstico
1. Verificação das permissões NTFS da pasta via `icacls C:\Compartilhado\Financeiro`, confirmando que apenas o grupo `CORP\GRP_Financeiro` possui permissão `Modify` (herança desabilitada).
2. Consulta aos grupos vinculados à conta do usuário via PowerShell (`Get-ADPrincipalGroupMembership carlos.souza`), identificando que o usuário não havia sido adicionado ao grupo de segurança do setor.

## Solução
Inclusão da conta no grupo `GRP_Financeiro` e orientação de logoff/logon na estação para atualização do token Kerberos:

```powershell
Add-ADGroupMember -Identity "GRP_Financeiro" -Members "carlos.souza"
