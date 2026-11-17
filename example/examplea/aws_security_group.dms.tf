resource "aws_security_group" "dms" {
  name        = "${var.name}-dms"
  description = "DMS replication instance"
  vpc_id      = data.aws_vpc.main.id

  egress {
    description = "Database traffic within the VPC"
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = [data.aws_vpc.main.cidr_block]
  }

  egress {
    description = "HTTPS within the VPC (S3/Secrets Manager endpoints)"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [data.aws_vpc.main.cidr_block]
  }

  tags = var.common_tags
}
