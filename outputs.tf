output "replication_instance" {
  description = "The DMS replication instance"
  value       = aws_dms_replication_instance.examplea
}

output "replication_subnet_group" {
  description = "The DMS replication subnet group"
  value       = aws_dms_replication_subnet_group.examplea
}

output "source_endpoint" {
  description = "The DMS source endpoint"
  value       = aws_dms_endpoint.source
  sensitive   = true
}

output "target_endpoint" {
  description = "The DMS target endpoint"
  value       = aws_dms_endpoint.target
  sensitive   = true
}

output "s3_endpoint" {
  description = "The DMS S3 target endpoint (empty list when create_s3_endpoint is false)"
  value       = aws_dms_s3_endpoint.examplea
}

output "replication_task" {
  description = "The DMS replication task"
  value       = aws_dms_replication_task.examplea
}

output "replication_config" {
  description = "The DMS Serverless replication config (empty list when create_serverless is false)"
  value       = aws_dms_replication_config.examplea
}
