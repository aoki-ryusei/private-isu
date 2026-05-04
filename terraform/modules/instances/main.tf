data "aws_iam_policy" "ssm_managed_instance_core" {
  arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_role" "ssm_instance" {
  name = "${var.name_prefix}-ssm-instance-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-ssm-instance-role"
  })
}

resource "aws_iam_role_policy_attachment" "ssm_managed_instance_core" {
  role       = aws_iam_role.ssm_instance.name
  policy_arn = data.aws_iam_policy.ssm_managed_instance_core.arn
}

resource "aws_iam_instance_profile" "ssm_instance" {
  name = "${var.name_prefix}-ssm-instance-profile"
  role = aws_iam_role.ssm_instance.name

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-ssm-instance-profile"
  })
}

resource "aws_instance" "server" {
  ami                         = var.server_ami_id
  instance_type               = var.server_instance_type
  subnet_id                   = var.subnet_id
  private_ip                  = var.server_private_ip
  vpc_security_group_ids      = [var.security_group_id]
  associate_public_ip_address = false
  iam_instance_profile        = aws_iam_instance_profile.ssm_instance.name
  user_data = templatefile("${path.module}/user_data_server.sh.tftpl", {
    app_repo_url        = var.app_repo_url
    app_repo_branch     = var.app_repo_branch
    app_deploy_commands = var.app_deploy_commands
    app_service_name    = var.app_service_name
  })

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-server"
    Role = "server"
  })
}

resource "aws_instance" "benchmarker" {
  ami                         = var.benchmarker_ami_id
  instance_type               = var.benchmarker_instance_type
  subnet_id                   = var.subnet_id
  private_ip                  = var.benchmarker_private_ip
  vpc_security_group_ids      = [var.security_group_id]
  associate_public_ip_address = false
  iam_instance_profile        = aws_iam_instance_profile.ssm_instance.name

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-benchmarker"
    Role = "benchmarker"
  })
}

resource "aws_eip" "server" {
  domain   = "vpc"
  instance = aws_instance.server.id

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-server-eip"
  })
}

resource "aws_eip" "benchmarker" {
  domain   = "vpc"
  instance = aws_instance.benchmarker.id

  tags = merge(var.common_tags, {
    Name = "${var.name_prefix}-benchmarker-eip"
  })
}
