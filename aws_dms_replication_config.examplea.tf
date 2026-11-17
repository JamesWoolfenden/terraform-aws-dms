resource "aws_dms_replication_config" "examplea" {
  count                         = var.create_serverless ? 1 : 0
  replication_config_identifier = "${var.name}-serverless"
  replication_type              = var.migration_type
  source_endpoint_arn           = aws_dms_endpoint.source.endpoint_arn
  target_endpoint_arn           = var.create_s3_endpoint ? aws_dms_s3_endpoint.examplea[0].endpoint_arn : aws_dms_endpoint.target.endpoint_arn
  table_mappings                = var.table_mappings
  replication_settings          = local.replication_task_settings
  start_replication             = var.start_replication_task

  compute_config {
    replication_subnet_group_id  = aws_dms_replication_subnet_group.examplea.replication_subnet_group_id
    vpc_security_group_ids       = var.security_group_ids
    kms_key_id                   = var.kms_key_arn
    multi_az                     = var.multi_az
    min_capacity_units           = var.serverless_min_capacity_units
    max_capacity_units           = var.serverless_max_capacity_units
    preferred_maintenance_window = var.preferred_maintenance_window
  }

  tags = var.common_tags
}
