# 🚀 Projeto: Stack de Monitoramento na AWS com Terraform e Docker

Este repositório contém um projeto de ponta-a-ponta para provisionar e configurar uma stack completa de monitoramento (Prometheus + Grafana) para uma aplicação web, tudo implantado na AWS como Infraestrutura como Código (IaC).

## 🎯 Objetivo

O objetivo é demonstrar um ciclo de DevOps completo:

1.  **Provisionar** a infraestrutura (um servidor EC2) na AWS usando **Terraform**.
2.  **Implantar** três serviços containerizados (App, Prometheus, Grafana) usando **Docker Compose**.
3.  **Monitorar** a aplicação em tempo real e visualizar os dados em dashboards.

---

## 🏗️ Arquitetura

Toda a infraestrutura é criada e gerenciada pelo Terraform. Após o provisionamento, a implantação da aplicação é feita via SSH/SCP.

- **Terraform:** Provisiona uma instância `t2.micro` (EC2) e um Grupo de Segurança (Firewall) que libera as portas:
  - `22` (SSH): Para nosso acesso e implantação.
  - `80` (App): Para acessar nossa aplicação Flask.
  - `3000` (Grafana): Para acessar o dashboard.
  - `9090` (Prometheus): Para acessar a UI do Prometheus.
- **Docker Compose:** Orquestra três contêineres que rodam no servidor EC2:
  1.  **`minha-app`**: Uma aplicação Python (Flask) que expõe métricas no endpoint `/metrics`.
  2.  **`prometheus`**: Configurado para "raspar" (scrape) as métricas do endpoint `/metrics` da aplicação.
  3.  **`grafana`**: Configurado para usar o Prometheus como fonte de dados (Data Source).

---

## 💻 Stack de Tecnologias

- **Infraestrutura como Código:** Terraform
- **Cloud:** AWS (EC2)
- **Containerização:** Docker & Docker Compose
- **Aplicação:** Python (Flask)
- **Coleta de Métricas:** Prometheus
- **Visualização:** Grafana

---

## 🛠️ Como Executar

Siga os passos abaixo para recriar todo o ambiente.

### Pré-requisitos

Antes de começar, garanta que você tenha:

- [Terraform CLI](https://learn.hashicorp.com/tutorials/terraform/install-cli) instalado.
- [AWS CLI](https://aws.amazon.com/pt/cli/) instalado e configurado com suas credenciais (`aws configure`).
- Um par de chaves SSH. Se não tiver, crie um:
  ```bash
  ssh-keygen -t rsa -b 2048 -f ./projeto_aws
  ```
