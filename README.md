# 📦 infra-video-sb

Repositório de infraestrutura responsável por provisionar o **Azure Service Bus** utilizado pelo microserviço de Vídeo, utilizando **Terraform** e **CI/CD automatizado via GitHub Actions**.

---

## 🎯 Objetivo

Provisionar de forma automatizada:

- Um **Resource Group** existente (`fiap-video-rg`) na região `Brazil South`
- Um **Namespace** do **Azure Service Bus** chamado `fiapvideosb`
- Uma **fila padrão** chamada `video-jobs`
- Regras de autorização SAS para acesso seguro às filas

Este repositório garante que o barramento de mensagens do sistema seja criado e mantido com **Infrastructure as Code (IaC)**, conforme exigido na **FASE 4** do projeto FIAP.

---

## ☁️ Serviços utilizados

- **Terraform** (>= 1.4)
- **Azure Service Bus**
- **Azure Resource Group**
- **GitHub Actions** (CI/CD)

---

## 🗂 Estrutura dos arquivos

| Arquivo                           | Função                                                       |
|-----------------------------------|--------------------------------------------------------------|
| `main.tf`                         | Define os recursos do Service Bus                            |
| `variables.tf`                    | Declara as variáveis de entrada                              |
| `terraform.tfvars`                | Define os valores reais para execução                        |
| `outputs.tf`                      | Exporta connection strings e nomes de filas                  |
| `.github/workflows/infra-sb.yml`  | Pipeline que executa o `terraform apply` via GitHub Actions  |

---

## 🧩 Recursos provisionados

- **Namespace:** `fiapvideosb`
- **Fila principal:** `video-jobs`
- **Regras SAS:**
  - `sendlisten` → conexão com permissão de envio e leitura
  - `send-only` → conexão com permissão apenas de envio (para Workers)

### 🔍 Exemplo de output sensível

```hcl
servicebus_namespace                   = "fiapvideosb"
servicebus_queue_name                  = "video-jobs"
servicebus_sendlisten_connection_string = <hidden>
servicebus_send_only_connection_string  = <hidden>
```

---

## 💡 Justificativa da escolha do Azure Service Bus

- ✅ **Mensageria confiável**: garante processamento assíncrono dos vídeos.  
- ✅ **Escalabilidade**: suporta picos de tráfego sem perder mensagens.  
- ✅ **Integração**: fácil uso com aplicações .NET, Node.js e microsserviços.  
- ✅ **Dead-letter e retry**: filas de mensagens problemáticas são armazenadas para análise.  
- ✅ **Gerenciado pela Azure**: não há necessidade de gerenciar brokers ou clusters manualmente.  

---

## 🚀 Como usar

### 1. Clonar o repositório

```bash
git clone https://github.com/PBatista/infra-video-sb.git
cd infra-video-sb
```

### 2. Definir variáveis no arquivo `terraform.tfvars`

```hcl
resource_group_name = "fiap-video-rg"
location            = "Brazil South"
sb_namespace_name   = "fiapvideosb"
sb_queue_name       = "video-jobs"
```

### 3. Executar o Terraform manualmente

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

### 4. Executar pelo GitHub Actions

O pipeline `.github/workflows/infra-sb.yml` aplica automaticamente o Terraform em pushes na branch `main`.  
> 🔑 É necessário configurar o secret **`AZURE_CREDENTIALS`** no GitHub, contendo as credenciais do Service Principal com acesso ao Resource Group `fiap-video-rg`.

---

## 🔐 Configuração do Secret `AZURE_CREDENTIALS`

Crie um Service Principal com acesso ao Resource Group:

```bash
az ad sp create-for-rbac   --name "github-actions-terraform"   --role "Contributor"   --scopes "/subscriptions/<SUBSCRIPTION_ID>/resourceGroups/fiap-video-rg"   --sdk-auth
```

Copie o JSON retornado e adicione no GitHub:

- Repo → **Settings** → **Secrets and variables** → **Actions** → **New repository secret**
- **Name:** `AZURE_CREDENTIALS`  
- **Value:** (cole o JSON completo)

---

Pronto 🎉  
O **Service Bus `fiapvideosb`** será criado e gerenciado automaticamente pelo Terraform via Actions.  
