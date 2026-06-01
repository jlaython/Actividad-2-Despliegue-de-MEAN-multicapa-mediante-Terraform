data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

resource "aws_iam_role" "app" {
  count = var.create_iam_instance_profile ? 1 : 0

  name = "${var.name_prefix}-app-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })

  tags = var.tags
}

resource "aws_iam_instance_profile" "app" {
  count = var.create_iam_instance_profile ? 1 : 0
  name  = "${var.name_prefix}-app-profile"
  role  = aws_iam_role.app[0].name
}

resource "aws_instance" "mongodb" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.mongodb_instance_type
  subnet_id                   = var.mongodb_subnet_id
  vpc_security_group_ids      = [var.mongo_security_group_id]
  key_name                    = var.key_name
  associate_public_ip_address = false

  user_data = templatefile("${path.module}/../../templates/mongodb_user_data.sh", {
    mongodb_port = var.mongodb_port
  })

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-mongodb"
    Role = "mongodb"
  })
}

resource "aws_instance" "app" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type               = var.app_instance_type
  subnet_id                   = var.app_subnet_id
  vpc_security_group_ids      = [var.app_security_group_id]
  key_name                    = var.key_name
  associate_public_ip_address = true
  iam_instance_profile        = var.create_iam_instance_profile ? aws_iam_instance_profile.app[0].name : null

  user_data = templatefile("${path.module}/../../templates/app_user_data.sh", {
    app_port         = var.app_port
    mongodb_private_ip = aws_instance.mongodb.private_ip
    mongodb_port     = var.mongodb_port
  })

  tags = merge(var.tags, {
    Name = "${var.name_prefix}-app"
    Role = "app"
  })

  depends_on = [aws_instance.mongodb]
}
