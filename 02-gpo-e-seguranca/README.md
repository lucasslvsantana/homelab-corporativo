# 02 - Políticas de Grupo (GPO) e Segurança

Implementação e gerenciamento centralizado de políticas de segurança e restrição de ambiente utilizando o **Group Policy Management (`gpmc.msc`)**.

## Políticas Implementadas

1. **Endurecimento de Senhas no Domínio (`Default Domain Policy`)**
   * **Escopo:** Global (aplicado a todas as contas e máquinas do domínio `CORP`).
   * **Configuração:** `Computer Configuration > Policies > Windows Settings > Security Settings > Account Policies > Password Policy`.
   * **Regra:** Exigência de comprimento mínimo de senha definido para **10 caracteres**, elevando a segurança contra ataques de força bruta.

2. **Restrição de Acesso ao Painel de Controle (`GPO_Bloqueio_Painel_Controle`)**
   * **Escopo:** Específico — vinculada à Unidade Organizacional **`Financeiro`** (`OU=Financeiro,OU=Empresa`).
   * **Configuração:** `User Configuration > Policies > Administrative Templates > Control Panel > Prohibit access to Control Panel and PC settings`.
   * **Regra:** Bloqueio do acesso às configurações do sistema para usuários finais do setor, reduzindo riscos de alterações indevidas nas estações de trabalho.

## Validação e Auditoria
Para forçar a sincronização imediata e auditar a aplicação das políticas no ambiente, foram utilizados os seguintes comandos administrativos:

```powershell
# Forçar atualização das políticas de computador e usuário
gpupdate /force

# Verificar políticas aplicadas (RSOP - Resultant Set of Policy)
gpresult /r
