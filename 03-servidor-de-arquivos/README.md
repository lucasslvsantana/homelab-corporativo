# 03 - Servidor de Arquivos e Permissões NTFS

Implementação de estrutura departamental de arquivos em rede (SMB) com isolamento de acesso baseado em grupos de segurança do Active Directory (modelo AGDLP).

## Arquitetura de Segurança Aplicada

* **Compartilhamento de Rede (SMB):** Pasta raiz `C:\Compartilhado` compartilhada como `\\DC-CORPORATIVO\Compartilhado` com acesso liberado para *Authenticated Users*, delegando o controle granular para o sistema de arquivos.
* **Controle de Acesso NTFS:** Quebra de herança (*Inheritance Disabled*) aplicada em todas as subpastas departamentais e remoção do grupo genérico `Users`, garantindo que apenas membros de cada setor visualizem e modifiquem seus respectivos arquivos.

| Diretório Local | Grupo Autorizado | Permissão NTFS |
| :--- | :--- | :--- |
| `C:\Compartilhado\TI` | `CORP\GRP_TI` | Modify (Modificar) |
| `C:\Compartilhado\Financeiro` | `CORP\GRP_Financeiro` | Modify (Modificar) |
| `C:\Compartilhado\RH` | `CORP\GRP_RH` | Modify (Modificar) |

## Automação e Execução
O provisionamento das pastas, compartilhamento SMB e regras de ACL foi automatizado via PowerShell no arquivo [`setup-pastas-ntfs.ps1`](./setup-pastas-ntfs.ps1).

```powershell
# Executar o provisionamento na VM
Set-ExecutionPolicy Bypass -Scope Process -Force
.\setup-pastas-ntfs.ps1

# Auditar as permissões NTFS aplicadas
icacls C:\Compartilhado\Financeiro
