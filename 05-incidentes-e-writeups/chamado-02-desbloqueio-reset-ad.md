# Chamado #02 — Conta Bloqueada e Redefinição de Senha (Conformidade GPO)

* **Solicitante:** Ana Silva (`ana.silva` — Setor RH)
* **Prioridade:** Alta | **Nível:** Suporte N2

## Sintoma
Usuária impossibilitada de efetuar logon na estação de trabalho após exceder o limite de tentativas incorretas de senha.

## Diagnóstico
Consulta do status da conta no Active Directory via PowerShell (`Get-ADUser ana.silva -Properties LockedOut, PasswordLastSet`), confirmando o atributo `LockedOut : True`.

## Solução
Desbloqueio da conta, definição de senha temporária atendendo ao requisito mínimo de 10 caracteres exigido pela `Default Domain Policy` e habilitação da troca obrigatória no próximo logon:

```powershell
Unlock-ADAccount -Identity "ana.silva"

$NovaSenha = ConvertTo-SecureString "TempRH@2026!" -AsPlainText -Force
Set-ADAccountPassword -Identity "ana.silva" -NewPassword $NovaSenha -Reset
Set-ADUser -Identity "ana.silva" -ChangePasswordAtLogon $true
