resource "aws_dms_replication_task" "examplea" {
  replication_task_id       = var.name
  migration_type            = var.migration_type
  replication_instance_arn  = aws_dms_replication_instance.examplea.replication_instance_arn
  source_endpoint_arn       = aws_dms_endpoint.source.endpoint_arn
  target_endpoint_arn       = aws_dms_endpoint.target.endpoint_arn
  table_mappings            = var.table_mappings
  replication_task_settings = local.replication_task_settings
  start_replication_task    = var.start_replication_task
  tags                      = var.common_tags
}
