output "replication_instance" {
  description = "The DMS replication instance"
  value       = module.dms.replication_instance
}

output "replication_task" {
  description = "The DMS replication task"
  value       = module.dms.replication_task
}

output "replication_config" {
  description = "The DMS Serverless replication config"
  value       = module.dms.replication_config
}

output "s3_endpoint" {
  description = "The DMS S3 target endpoint"
  value       = module.dms.s3_endpoint
}
