data "aws_caller_identity" "current" {}

data "aws_vpc" "main" {
  id = var.vpc_id
}

data "aws_subnets" "private" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.main.id]
  }
  tags = {
    Tier = "private"
  }
}

data "aws_secretsmanager_secret" "source" {
  name = "${var.name}-source"
}

data "aws_secretsmanager_secret" "target" {
  name = "${var.name}-target"
}

data "aws_iam_role" "dms_secrets" {
  name = "${var.name}-dms-secrets"
}

data "aws_iam_role" "dms_s3" {
  name = "dms-access-for-endpoint"
}

data "aws_s3_bucket" "target" {
  bucket = "${var.name}-dms-target"
}
