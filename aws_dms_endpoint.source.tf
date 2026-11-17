resource "aws_dms_endpoint" "source" {
  endpoint_id                     = "${var.name}-source"
  endpoint_type                   = "source"
  engine_name                     = var.source_engine_name
  database_name                   = var.source_database_name
  ssl_mode                        = var.source_ssl_mode
  certificate_arn                 = var.source_certificate_arn
  kms_key_arn                     = var.kms_key_arn
  secrets_manager_arn             = var.source_secrets_manager_arn
  secrets_manager_access_role_arn = var.secrets_manager_access_role_arn
  extra_connection_attributes     = var.source_extra_connection_attributes
  tags                            = var.common_tags
}
