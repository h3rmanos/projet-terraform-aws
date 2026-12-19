# ami amazon linux 2023 (pas d'id en dur)
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_security_group" "web" {
  name        = "${var.project}-${var.env}-web-sg"
  description = "HTTP entrant uniquement, tout le trafic sortant"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.project}-${var.env}-web-sg"
  }
}

# seulement http, pas de ssh
resource "aws_vpc_security_group_ingress_rule" "http" {
  #checkov:skip=CKV_AWS_260:serveur web public, http depuis internet impose par les consignes
  description       = "HTTP depuis internet"
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  description       = "SSH depuis internet (test echec volontaire)"
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "all" {
  description       = "Tout le trafic sortant"
  security_group_id = aws_security_group.web.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_instance" "web" {
  #checkov:skip=CKV_AWS_88:ip publique imposee par les consignes (acces http direct)
  #checkov:skip=CKV_AWS_126:monitoring detaille payant, pas utile pour un env de cours
  #checkov:skip=CKV2_AWS_41:pas d appel aws depuis l instance et creation de role iam impossible dans le learner lab
  ami                         = data.aws_ssm_parameter.al2023.value
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true
  ebs_optimized               = true

  # imdsv2 obligatoire
  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    encrypted = true
  }

  user_data = templatefile("${path.module}/templates/user_data.sh.tpl", {
    project = var.project
    env     = var.env
  })
  user_data_replace_on_change = true

  tags = {
    Name = "${var.project}-${var.env}-web"
  }
}
