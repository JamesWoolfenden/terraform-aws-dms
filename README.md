# terraform-aws-dms

[![Build Status](https://github.com/JamesWoolfenden/terraform-aws-dms/workflows/Verify/badge.svg?branch=main)](https://github.com/JamesWoolfenden/terraform-aws-dms)
[![Latest Release](https://img.shields.io/github/release/JamesWoolfenden/terraform-aws-dms.svg)](https://github.com/JamesWoolfenden/terraform-aws-dms/releases/latest)
[![GitHub tag (latest SemVer)](https://img.shields.io/github/tag/JamesWoolfenden/terraform-aws-dms.svg?label=latest)](https://github.com/JamesWoolfenden/terraform-aws-dms/releases/latest)
![Terraform Version](https://img.shields.io/badge/tf-%3E%3D1.5.0-blue.svg)
[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)

Terraform module for AWS Database Migration Service (DMS). It creates a replication subnet group, a
replication instance, source and target endpoints, an optional S3 target endpoint, a replication task
and an optional DMS Serverless replication config.

Secure defaults: the replication instance is private, Multi-AZ, KMS (CMK) encrypted with automatic
minor upgrades; endpoints use `ssl_mode = "verify-full"`, a CMK and Secrets Manager for credentials (no
plaintext passwords); S3 output is SSE-KMS with a private object ACL; task logging and validation are on.

---

It's 100% Open Source and licensed under the [APACHE2](LICENSE).

## Usage

Include this repository as a module in your existing Terraform code:

```hcl
module "dms" {
  source                          = "JamesWoolfenden/dms/aws"
  version                         = "0.0.1"
  common_tags                     = var.common_tags
  name                            = "examplea"
  subnet_ids                      = var.private_subnet_ids
  security_group_ids              = [aws_security_group.dms.id]
  kms_key_arn                     = aws_kms_key.dms.arn
  source_secrets_manager_arn      = aws_secretsmanager_secret.source.arn
  target_secrets_manager_arn      = aws_secretsmanager_secret.target.arn
  secrets_manager_access_role_arn = aws_iam_role.dms_secrets.arn
  table_mappings                  = file("${path.module}/table-mappings.json")
}
```

A fuller example, including supporting resources, is in the **example/examplea** folder.

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

No requirements.

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_dms_endpoint.source](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dms_endpoint) | resource |
| [aws_dms_endpoint.target](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dms_endpoint) | resource |
| [aws_dms_replication_config.examplea](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dms_replication_config) | resource |
| [aws_dms_replication_instance.examplea](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dms_replication_instance) | resource |
| [aws_dms_replication_subnet_group.examplea](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dms_replication_subnet_group) | resource |
| [aws_dms_replication_task.examplea](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dms_replication_task) | resource |
| [aws_dms_s3_endpoint.examplea](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/dms_s3_endpoint) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_allocated_storage"></a> [allocated\_storage](#input\_allocated\_storage) | Storage (GB) allocated to the replication instance | `number` | `50` | no |
| <a name="input_allow_major_version_upgrade"></a> [allow\_major\_version\_upgrade](#input\_allow\_major\_version\_upgrade) | Allow major version upgrades | `bool` | `false` | no |
| <a name="input_apply_immediately"></a> [apply\_immediately](#input\_apply\_immediately) | Apply modifications immediately rather than in the maintenance window | `bool` | `false` | no |
| <a name="input_auto_minor_version_upgrade"></a> [auto\_minor\_version\_upgrade](#input\_auto\_minor\_version\_upgrade) | Apply minor engine upgrades automatically during the maintenance window | `bool` | `true` | no |
| <a name="input_common_tags"></a> [common\_tags](#input\_common\_tags) | This is to help you add tags to your cloud objects | `map(any)` | n/a | yes |
| <a name="input_create_s3_endpoint"></a> [create\_s3\_endpoint](#input\_create\_s3\_endpoint) | Create an S3 target endpoint | `bool` | `false` | no |
| <a name="input_create_serverless"></a> [create\_serverless](#input\_create\_serverless) | Create a DMS Serverless replication config | `bool` | `false` | no |
| <a name="input_enable_task_logging"></a> [enable\_task\_logging](#input\_enable\_task\_logging) | Enable CloudWatch logging for the replication task (used by the default settings) | `bool` | `true` | no |
| <a name="input_engine_version"></a> [engine\_version](#input\_engine\_version) | DMS engine version | `string` | `null` | no |
| <a name="input_kms_key_arn"></a> [kms\_key\_arn](#input\_kms\_key\_arn) | Customer managed KMS key ARN used to encrypt the replication instance storage, endpoints and S3 output | `string` | n/a | yes |
| <a name="input_migration_type"></a> [migration\_type](#input\_migration\_type) | Migration type: full-load, cdc, full-load-and-cdc | `string` | `"full-load-and-cdc"` | no |
| <a name="input_multi_az"></a> [multi\_az](#input\_multi\_az) | Deploy the replication instance (or serverless compute) across multiple AZs | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name/identifier prefix used for all DMS resources | `string` | n/a | yes |
| <a name="input_network_type"></a> [network\_type](#input\_network\_type) | IP addressing protocol: IPV4 or DUAL | `string` | `"IPV4"` | no |
| <a name="input_preferred_maintenance_window"></a> [preferred\_maintenance\_window](#input\_preferred\_maintenance\_window) | Weekly maintenance window (UTC) | `string` | `"sun:03:00-sun:04:00"` | no |
| <a name="input_publicly_accessible"></a> [publicly\_accessible](#input\_publicly\_accessible) | Whether the replication instance has a public IP | `bool` | `false` | no |
| <a name="input_replication_instance_class"></a> [replication\_instance\_class](#input\_replication\_instance\_class) | DMS replication instance class | `string` | `"dms.t3.medium"` | no |
| <a name="input_replication_task_settings"></a> [replication\_task\_settings](#input\_replication\_task\_settings) | JSON task settings; when null a default with CloudWatch logging and validation enabled is used | `string` | `null` | no |
| <a name="input_s3_bucket_folder"></a> [s3\_bucket\_folder](#input\_s3\_bucket\_folder) | Folder prefix within the S3 bucket | `string` | `null` | no |
| <a name="input_s3_bucket_name"></a> [s3\_bucket\_name](#input\_s3\_bucket\_name) | S3 bucket name for the S3 endpoint | `string` | `""` | no |
| <a name="input_s3_canned_acl_for_objects"></a> [s3\_canned\_acl\_for\_objects](#input\_s3\_canned\_acl\_for\_objects) | Canned ACL applied to objects written by DMS | `string` | `"private"` | no |
| <a name="input_s3_compression_type"></a> [s3\_compression\_type](#input\_s3\_compression\_type) | Compression for S3 objects: GZIP or NONE | `string` | `"GZIP"` | no |
| <a name="input_s3_data_format"></a> [s3\_data\_format](#input\_s3\_data\_format) | Output format for S3 objects: csv or parquet | `string` | `"parquet"` | no |
| <a name="input_s3_encryption_mode"></a> [s3\_encryption\_mode](#input\_s3\_encryption\_mode) | Server side encryption mode for S3 objects: SSE\_S3 or SSE\_KMS | `string` | `"SSE_KMS"` | no |
| <a name="input_s3_expected_bucket_owner"></a> [s3\_expected\_bucket\_owner](#input\_s3\_expected\_bucket\_owner) | Account ID expected to own the S3 bucket (prevents bucket sniping) | `string` | `null` | no |
| <a name="input_s3_service_access_role_arn"></a> [s3\_service\_access\_role\_arn](#input\_s3\_service\_access\_role\_arn) | IAM role ARN DMS assumes to write to the S3 bucket | `string` | `""` | no |
| <a name="input_s3_ssl_mode"></a> [s3\_ssl\_mode](#input\_s3\_ssl\_mode) | SSL mode for the S3 endpoint | `string` | `null` | no |
| <a name="input_secrets_manager_access_role_arn"></a> [secrets\_manager\_access\_role\_arn](#input\_secrets\_manager\_access\_role\_arn) | IAM role ARN DMS assumes to read the endpoint secrets | `string` | n/a | yes |
| <a name="input_security_group_ids"></a> [security\_group\_ids](#input\_security\_group\_ids) | Security group IDs attached to the replication instance / serverless compute | `list(string)` | n/a | yes |
| <a name="input_serverless_max_capacity_units"></a> [serverless\_max\_capacity\_units](#input\_serverless\_max\_capacity\_units) | Maximum DMS capacity units for serverless replication | `number` | `4` | no |
| <a name="input_serverless_min_capacity_units"></a> [serverless\_min\_capacity\_units](#input\_serverless\_min\_capacity\_units) | Minimum DMS capacity units for serverless replication | `number` | `1` | no |
| <a name="input_source_certificate_arn"></a> [source\_certificate\_arn](#input\_source\_certificate\_arn) | DMS certificate ARN used to verify the source endpoint (required for verify-ca/verify-full) | `string` | `null` | no |
| <a name="input_source_database_name"></a> [source\_database\_name](#input\_source\_database\_name) | Source database name | `string` | `null` | no |
| <a name="input_source_engine_name"></a> [source\_engine\_name](#input\_source\_engine\_name) | Source endpoint engine name | `string` | `"postgres"` | no |
| <a name="input_source_extra_connection_attributes"></a> [source\_extra\_connection\_attributes](#input\_source\_extra\_connection\_attributes) | Extra connection attributes for the source endpoint | `string` | `null` | no |
| <a name="input_source_secrets_manager_arn"></a> [source\_secrets\_manager\_arn](#input\_source\_secrets\_manager\_arn) | Secrets Manager secret ARN holding the source connection credentials | `string` | n/a | yes |
| <a name="input_source_ssl_mode"></a> [source\_ssl\_mode](#input\_source\_ssl\_mode) | SSL mode for the source endpoint: none, require, verify-ca, verify-full | `string` | `"verify-full"` | no |
| <a name="input_start_replication_task"></a> [start\_replication\_task](#input\_start\_replication\_task) | Start the replication task/config once created | `bool` | `false` | no |
| <a name="input_subnet_ids"></a> [subnet\_ids](#input\_subnet\_ids) | Private subnet IDs for the DMS replication subnet group | `list(string)` | n/a | yes |
| <a name="input_table_mappings"></a> [table\_mappings](#input\_table\_mappings) | JSON table mapping rules | `string` | n/a | yes |
| <a name="input_target_certificate_arn"></a> [target\_certificate\_arn](#input\_target\_certificate\_arn) | DMS certificate ARN used to verify the target endpoint (required for verify-ca/verify-full) | `string` | `null` | no |
| <a name="input_target_database_name"></a> [target\_database\_name](#input\_target\_database\_name) | Target database name | `string` | `null` | no |
| <a name="input_target_engine_name"></a> [target\_engine\_name](#input\_target\_engine\_name) | Target endpoint engine name | `string` | `"aurora-postgresql"` | no |
| <a name="input_target_extra_connection_attributes"></a> [target\_extra\_connection\_attributes](#input\_target\_extra\_connection\_attributes) | Extra connection attributes for the target endpoint | `string` | `null` | no |
| <a name="input_target_secrets_manager_arn"></a> [target\_secrets\_manager\_arn](#input\_target\_secrets\_manager\_arn) | Secrets Manager secret ARN holding the target connection credentials | `string` | n/a | yes |
| <a name="input_target_ssl_mode"></a> [target\_ssl\_mode](#input\_target\_ssl\_mode) | SSL mode for the target endpoint: none, require, verify-ca, verify-full | `string` | `"verify-full"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_replication_config"></a> [replication\_config](#output\_replication\_config) | The DMS Serverless replication config (empty list when create\_serverless is false) |
| <a name="output_replication_instance"></a> [replication\_instance](#output\_replication\_instance) | The DMS replication instance |
| <a name="output_replication_subnet_group"></a> [replication\_subnet\_group](#output\_replication\_subnet\_group) | The DMS replication subnet group |
| <a name="output_replication_task"></a> [replication\_task](#output\_replication\_task) | The DMS replication task |
| <a name="output_s3_endpoint"></a> [s3\_endpoint](#output\_s3\_endpoint) | The DMS S3 target endpoint (empty list when create\_s3\_endpoint is false) |
| <a name="output_source_endpoint"></a> [source\_endpoint](#output\_source\_endpoint) | The DMS source endpoint |
| <a name="output_target_endpoint"></a> [target\_endpoint](#output\_target\_endpoint) | The DMS target endpoint |
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->

## Policy

This is the policy required to build this project:

<!-- BEGINNING OF PRE-COMMIT-PIKE DOCS HOOK -->
The Terraform resource required is:

```golang
# apply role — full permissions for terraform apply
resource "aws_iam_policy" "terraform_pike" {
  name_prefix = "terraform_pike"
  path        = "/"
  description = "Pike Autogenerated policy from IAC"

  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "VisualEditor0",
            "Effect": "Allow",
            "Action": [
                "dms:AddTagsToResource",
                "dms:CreateEndpoint",
                "dms:CreateReplicationConfig",
                "dms:CreateReplicationInstance",
                "dms:CreateReplicationSubnetGroup",
                "dms:CreateReplicationTask",
                "dms:DeleteEndpoint",
                "dms:DeleteReplicationConfig",
                "dms:DeleteReplicationInstance",
                "dms:DeleteReplicationSubnetGroup",
                "dms:DeleteReplicationTask",
                "dms:DescribeEndpoints",
                "dms:DescribeReplicationConfigs",
                "dms:DescribeReplicationInstances",
                "dms:DescribeReplicationSubnetGroups",
                "dms:ListTagsForResource",
                "dms:ModifyEndpoint",
                "dms:ModifyReplicationConfig",
                "dms:ModifyReplicationInstance",
                "dms:ModifyReplicationSubnetGroup",
                "dms:ModifyReplicationTask",
                "dms:RemoveTagsFromResource"
            ],
            "Resource": [
                "*"
            ]
        },
        {
            "Sid": "VisualEditor1",
            "Effect": "Allow",
            "Action": [
                "iam:AttachRolePolicy",
                "iam:CreateServiceLinkedRole",
                "iam:DeleteServiceLinkedRole",
                "iam:GetServiceLinkedRoleDeletionStatus",
                "iam:PassRole",
                "iam:PutRolePolicy",
                "iam:UpdateRoleDescription"
            ],
            "Resource": [
                "*"
            ]
        }
    ]
})
}


```
<!-- END OF PRE-COMMIT-PIKE DOCS HOOK -->

## Help

**Got a question?**

File a GitHub [issue](https://github.com/JamesWoolfenden/terraform-aws-dms/issues).

## Contributing

### Bug Reports & Feature Requests

Please use the [issue tracker](https://github.com/JamesWoolfenden/terraform-aws-dms/issues) to report any bugs or file feature requests.

## Copyrights

Copyright © 2019-2026 James Woolfenden

## License

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)

See [LICENSE](LICENSE) for full details.

Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements. See the NOTICE file
distributed with this work for additional information
regarding copyright ownership. The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License. You may obtain a copy of the License at

<https://www.apache.org/licenses/LICENSE-2.0>

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied. See the License for the
specific language governing permissions and limitations
under the License.

### Contributors

[![James Woolfenden][jameswoolfenden_avatar]][jameswoolfenden_homepage]<br/>[James Woolfenden][jameswoolfenden_homepage]

[jameswoolfenden_homepage]: https://github.com/jameswoolfenden
[jameswoolfenden_avatar]: https://github.com/jameswoolfenden.png?size=150
