provider "aws" {
  region = "us-east-1"
}

resource "aws_key_pair" "minha_chave" {
  key_name   = "chave-projeto-monitoramento"
  public_key = file("id_rsa.pub")
}

resource "aws_security_group" "nosso_sg" {
  name        = "projeto-monitoramento"
  description = "Permite trafego para nosso stack"

  #Permite SSH
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  #Permite acesso à aplicação
  ingress {
    description = "Permite acesso a aplicacao (porta 5000)"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Permite acesso ao Prometheus (porta 9090)"
    from_port   = 9090
    to_port     = 9090
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Permite acesso ao Grafana (porta 3000)"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  #Permite todo o tráfego de saída
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Criação da instância EC2
resource "aws_instance" "nosso_servidor" {
  ami             = "ami-0cff7528ff583bf9a" # Amazon Linux 2 AMI
  instance_type   = "t2.micro"
  security_groups = [aws_security_group.nosso_sg.name]

  key_name = aws_key_pair.minha_chave.key_name

  # Script de inicialização para instalar Docker e Docker Compose
  user_data = <<-EOF
                #!/bin/bash
              sudo yum update -y
              sudo yum install docker -y
              sudo service docker start
              sudo usermod -a -G docker ec2-user
              
              # Instalando Docker Compose
              sudo curl -L "https://github.com/docker/compose/releases/download/1.29.2/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
              sudo chmod +x /usr/local/bin/docker-compose
              
              # Criar a pasta do projeto
              mkdir /home/ec2-user/projeto
              cd /home/ec2-user/projeto
              EOF

  tags = {
    Name = "Servidor-Monitoramento"
  }
}

# Para saber o IP público da instância
output "instance_ip" {
  value = aws_instance.nosso_servidor.public_ip
}

output "instrucao_conexao" {
  value = "ssh -i ~/.ssh/projeto_aws ec2-user@${aws_instance.nosso_servidor.public_ip}"
}
