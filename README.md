# 🏢 Homelab Corporativo — Simulação de Rotinas SysAdmin / N2

Ambiente virtualizado desenvolvido para simular rotinas reais de administração de sistemas e suporte técnico N2 em infraestrutura Microsoft, abrangendo provisionamento de identidade, políticas de grupo, controle de acesso NTFS, serviços de rede e documentação de incidentes.

## 🖥️ Arquitetura do Ambiente (v1.0)
* **Hypervisor:** Oracle VM VirtualBox
* **Sistema Operacional:** Windows Server 2022 Standard (Desktop Experience)
* **Hostname:** `DC-CORPORATIVO`
* **Domínio:** `CORP`
* **Configuração de Rede:** Modo Bridge com endereçamento IP estático e DNS integrado ao AD

## 📂 Estrutura do Repositório

| Módulo | Descrição | Status |
| :--- | :--- | :---: |
| [`01-active-directory`](./01-active-directory) | Promoção do Controlador de Domínio e criação automatizada de OUs, grupos e usuários via PowerShell. | ✅ v1.0 |
| [`02-gpo-e-seguranca`](./02-gpo-e-seguranca) | Endurecimento de política de senhas e restrições departamentais via Group Policy Management (`gpmc.msc`). | ✅ v1.0 |
| [`03-servidor-de-arquivos`](./03-servidor-de-arquivos) | Compartilhamento SMB e isolamento de pastas por setor com quebra de herança e permissões NTFS. | ✅ v1.0 |
| [`04-servicos-e-impressao`](./04-servicos-e-impressao) | Validação de zonas DNS integradas ao AD e provisionamento de fila de impressão compartilhada. | ✅ v1.0 |
| [`05-incidentes-e-writeups`](./05-incidentes-e-writeups) | Relatórios técnicos de troubleshooting N2 no formato *Sintoma → Diagnóstico → Solução*. | ✅ v1.0 |

## 🛠️ Habilidades Praticadas
* **Virtualização e Infraestrutura Base:** Dimensionamento de disco rígido virtual (VDI) e configuração de interfaces de rede no VirtualBox para comunicação em rede local.
* **Administração de Windows Server:** Familiarização com as consoles nativas de gerenciamento (*Server Manager*, *Active Directory Users and Computers*, *Group Policy Management*, *DNS Manager* e gerenciamento de permissões NTFS).
* **Pesquisa Técnica e Scripting (PowerShell):** Uso combinado da documentação oficial da Microsoft e inteligência artificial (Gemini) para pesquisar cmdlets, compreender parâmetros e adaptar scripts de provisionamento e auditoria.
* **Documentação Técnica:** Padronização de procedimentos e write-ups de incidentes utilizando Markdown no GitHub.

## 🚀 Próximos Passos (Roadmap v2.0)
* [ ] **Revisão Técnica:** Revisar linha por linha os scripts e configurações aplicados no ambiente para consolidar o domínio das ferramentas.
* [ ] **Mapeamento e Automação:** Identificar tarefas manuais e repetitivas da rotina de suporte/infraestrutura para automatizá-las (via PowerShell, Python ou ferramentas nativas do sistema).
* [ ] **Expansão de Topologia (Child Domain):** Subir uma segunda VM para praticar a criação e gestão de um **domínio filho** (*Child Domain* / árvore de domínio no AD DS) e relações de confiança.
