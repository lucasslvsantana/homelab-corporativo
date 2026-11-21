# Script de provisionamento do Servidor de Arquivos e Permissões NTFS
# Domínio: CORP | Servidor: DC-CORPORATIVO

$CaminhoRaiz = "C:\Compartilhado"
$Setores = @("TI", "Financeiro", "RH")

# 1. Criar a pasta raiz e compartilhá-la na rede (Controle via NTFS)
New-Item -Path $CaminhoRaiz -ItemType Directory -Force
New-SmbShare -Name "Compartilhado" -Path $CaminhoRaiz -FullAccess "Authenticated Users"

# 2. Criar subpastas, quebrar herança e aplicar permissões NTFS por grupo
foreach ($Setor in $Setores) {
    $CaminhoSetor = "$CaminhoRaiz\$Setor"
    $GrupoSetor = "CORP\GRP_$Setor"

    New-Item -Path $CaminhoSetor -ItemType Directory -Force

    # Obter ACL atual e desabilitar herança (removendo permissões herdadas)
    $Acl = Get-Acl -Path $CaminhoSetor
    $Acl.SetAccessRuleProtection($true, $false)

    # Garantir acesso administrativo (SYSTEM e Administrators)
    $RegraSystem = New-Object System.Security.AccessControl.FileSystemAccessRule("NT AUTHORITY\SYSTEM", "FullControl", "ContainerInherit,ObjectInherit", "None", "Allow")
    $RegraAdmin = New-Object System.Security.AccessControl.FileSystemAccessRule("BUILTIN\Administrators", "FullControl", "ContainerInherit,ObjectInherit", "None", "Allow")

    # Aplicar permissão de Modificação (Modify) apenas para o grupo do setor
    $RegraSetor = New-Object System.Security.AccessControl.FileSystemAccessRule($GrupoSetor, "Modify", "ContainerInherit,ObjectInherit", "None", "Allow")

    $Acl.AddAccessRule($RegraSystem)
    $Acl.AddAccessRule($RegraAdmin)
    $Acl.AddAccessRule($RegraSetor)

    Set-Acl -Path $CaminhoSetor -AclObject $Acl
}

Write-Output "Pastas compartilhadas e permissoes NTFS configuradas com sucesso!"
