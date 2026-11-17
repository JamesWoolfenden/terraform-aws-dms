resource "aws_dms_replication_instance" "examplea" {
  replication_instance_id      = var.name
  replication_instance_class   = var.replication_instance_class
  allocated_storage            = var.allocated_storage
  engine_version               = var.engine_version
  kms_key_arn                  = var.kms_key_arn
  publicly_accessible          = var.publicly_accessible
  multi_az                     = var.multi_az
  auto_minor_version_upgrade   = var.auto_minor_version_upgrade
  allow_major_version_upgrade  = var.allow_major_version_upgrade
  apply_immediately            = var.apply_immediately
  preferred_maintenance_window = var.preferred_maintenance_window
  network_type                 = var.network_type
  replication_subnet_group_id  = aws_dms_replication_subnet_group.examplea.replication_subnet_group_id
  vpc_security_group_ids       = var.security_group_ids
  tags                         = var.common_tags
}
