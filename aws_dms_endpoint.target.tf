resource "aws_dms_endpoint" "target" {
  endpoint_id                     = "${var.name}-target"
  endpoint_type                   = "target"
  engine_name                     = var.target_engine_name
  database_name                   = var.target_database_name
  ssl_mode                        = var.target_ssl_mode
  certificate_arn                 = var.target_certificate_arn
  kms_key_arn                     = var.kms_key_arn
  secrets_manager_arn             = var.target_secrets_manager_arn
  secrets_manager_access_role_arn = var.secrets_manager_access_role_arn
  extra_connection_attributes     = var.target_extra_connection_attributes
  tags                            = var.common_tags
}
