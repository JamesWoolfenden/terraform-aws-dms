resource "aws_dms_s3_endpoint" "examplea" {
  count                             = var.create_s3_endpoint ? 1 : 0
  endpoint_id                       = "${var.name}-s3"
  endpoint_type                     = "target"
  bucket_name                       = var.s3_bucket_name
  bucket_folder                     = var.s3_bucket_folder
  expected_bucket_owner             = var.s3_expected_bucket_owner
  service_access_role_arn           = var.s3_service_access_role_arn
  encryption_mode                   = var.s3_encryption_mode
  server_side_encryption_kms_key_id = var.kms_key_arn
  kms_key_arn                       = var.kms_key_arn
  canned_acl_for_objects            = var.s3_canned_acl_for_objects
  ssl_mode                          = var.s3_ssl_mode
  data_format                       = var.s3_data_format
  compression_type                  = var.s3_compression_type
  tags                              = var.common_tags
}
