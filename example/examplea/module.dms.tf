# holden:ignore:HLD_TF_026 example consumes the module from the repository root by design
module "dms" {
  source                          = "../../"
  common_tags                     = var.common_tags
  name                            = var.name
  subnet_ids                      = data.aws_subnets.private.ids
  security_group_ids              = [aws_security_group.dms.id]
  kms_key_arn                     = aws_kms_key.dms.arn
  source_secrets_manager_arn      = data.aws_secretsmanager_secret.source.arn
  target_secrets_manager_arn      = data.aws_secretsmanager_secret.target.arn
  secrets_manager_access_role_arn = data.aws_iam_role.dms_secrets.arn
  source_certificate_arn          = var.source_certificate_arn
  target_certificate_arn          = var.target_certificate_arn
  create_s3_endpoint              = true
  s3_bucket_name                  = data.aws_s3_bucket.target.id
  s3_expected_bucket_owner        = data.aws_caller_identity.current.account_id
  s3_service_access_role_arn      = data.aws_iam_role.dms_s3.arn
  create_serverless               = true
  table_mappings = jsonencode({
    rules = [{
      rule-type      = "selection"
      rule-id        = "1"
      rule-name      = "1"
      rule-action    = "include"
      object-locator = { schema-name = "public", table-name = "%" }
    }]
  })
}
