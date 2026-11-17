variable "common_tags" {
  description = "This is to help you add tags to your cloud objects"
  type        = map(any)

  validation {
    condition     = length(var.common_tags) <= 50
    error_message = "common_tags can hold at most 50 tags (the AWS per-resource limit)."
  }
}

variable "name" {
  description = "Name/identifier prefix used for all DMS resources"
  type        = string
  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9-]{0,54}$", var.name))
    error_message = "name must start with a letter and contain only letters, digits and hyphens (max 55 chars)."
  }
}

variable "subnet_ids" {
  description = "Private subnet IDs for the DMS replication subnet group"
  type        = list(string)
  validation {
    condition     = length(var.subnet_ids) >= 2 && alltrue([for s in var.subnet_ids : can(regex("^subnet-", s))])
    error_message = "subnet_ids must contain at least two subnet IDs (subnet-...) in different AZs."
  }
}

variable "security_group_ids" {
  description = "Security group IDs attached to the replication instance / serverless compute"
  type        = list(string)
  validation {
    condition     = alltrue([for s in var.security_group_ids : can(regex("^sg-", s))])
    error_message = "security_group_ids must be security group IDs (sg-...)."
  }
}

variable "kms_key_arn" {
  description = "Customer managed KMS key ARN used to encrypt the replication instance storage, endpoints and S3 output"
  type        = string
  validation {
    condition     = can(regex("^arn:aws[a-z-]*:kms:", var.kms_key_arn))
    error_message = "kms_key_arn must be a KMS key ARN."
  }
}

variable "replication_instance_class" {
  description = "DMS replication instance class"
  type        = string
  default     = "dms.t3.medium"
  validation {
    condition     = can(regex("^dms\\.", var.replication_instance_class))
    error_message = "replication_instance_class must be a DMS instance class such as dms.t3.medium."
  }
}

variable "allocated_storage" {
  description = "Storage (GB) allocated to the replication instance"
  type        = number
  default     = 50
  validation {
    condition     = var.allocated_storage >= 5 && var.allocated_storage <= 6144
    error_message = "allocated_storage must be between 5 and 6144 GB."
  }
}

variable "engine_version" {
  description = "DMS engine version"
  type        = string
  default     = null
  validation {
    condition     = var.engine_version == null || can(regex("^[0-9]+\\.[0-9]+", var.engine_version))
    error_message = "engine_version must look like 3.5.3."
  }
}

variable "publicly_accessible" {
  description = "Whether the replication instance has a public IP"
  type        = bool
  default     = false
}

variable "multi_az" {
  description = "Deploy the replication instance (or serverless compute) across multiple AZs"
  type        = bool
  default     = true
}

variable "auto_minor_version_upgrade" {
  description = "Apply minor engine upgrades automatically during the maintenance window"
  type        = bool
  default     = true
}

variable "allow_major_version_upgrade" {
  description = "Allow major version upgrades"
  type        = bool
  default     = false
}

variable "apply_immediately" {
  description = "Apply modifications immediately rather than in the maintenance window"
  type        = bool
  default     = false
}

variable "preferred_maintenance_window" {
  description = "Weekly maintenance window (UTC)"
  type        = string
  default     = "sun:03:00-sun:04:00"
  validation {
    condition     = can(regex("^(mon|tue|wed|thu|fri|sat|sun):[0-2][0-9]:[0-5][0-9]-(mon|tue|wed|thu|fri|sat|sun):[0-2][0-9]:[0-5][0-9]$", var.preferred_maintenance_window))
    error_message = "preferred_maintenance_window must be ddd:hh24:mi-ddd:hh24:mi."
  }
}

variable "network_type" {
  description = "IP addressing protocol: IPV4 or DUAL"
  type        = string
  default     = "IPV4"
  validation {
    condition     = contains(["IPV4", "DUAL"], var.network_type)
    error_message = "network_type must be IPV4 or DUAL."
  }
}

variable "source_engine_name" {
  description = "Source endpoint engine name"
  type        = string
  default     = "postgres"
  validation {
    condition     = length(var.source_engine_name) > 0
    error_message = "source_engine_name must not be empty."
  }
}

variable "source_database_name" {
  description = "Source database name"
  type        = string
  default     = null
  validation {
    condition     = var.source_database_name == null || length(var.source_database_name) > 0
    error_message = "source_database_name must be null or non-empty."
  }
}

variable "source_ssl_mode" {
  description = "SSL mode for the source endpoint: none, require, verify-ca, verify-full"
  type        = string
  default     = "verify-full"
  validation {
    condition     = contains(["none", "require", "verify-ca", "verify-full"], var.source_ssl_mode)
    error_message = "ssl_mode must be one of none, require, verify-ca, verify-full."
  }
}

variable "source_certificate_arn" {
  description = "DMS certificate ARN used to verify the source endpoint (required for verify-ca/verify-full)"
  type        = string
  default     = null
  validation {
    condition     = var.source_certificate_arn == null || can(regex("^arn:aws[a-z-]*:dms:", var.source_certificate_arn))
    error_message = "source_certificate_arn must be a DMS certificate ARN."
  }
}

variable "source_secrets_manager_arn" {
  description = "Secrets Manager secret ARN holding the source connection credentials"
  type        = string
  sensitive   = true
  validation {
    condition     = can(regex("^arn:aws[a-z-]*:secretsmanager:", var.source_secrets_manager_arn))
    error_message = "source_secrets_manager_arn must be a Secrets Manager secret ARN."
  }
}

variable "source_extra_connection_attributes" {
  description = "Extra connection attributes for the source endpoint"
  type        = string
  default     = null
  validation {
    condition     = var.source_extra_connection_attributes == null || length(var.source_extra_connection_attributes) > 0
    error_message = "source_extra_connection_attributes must be null or non-empty."
  }
}

variable "target_engine_name" {
  description = "Target endpoint engine name"
  type        = string
  default     = "aurora-postgresql"
  validation {
    condition     = length(var.target_engine_name) > 0
    error_message = "target_engine_name must not be empty."
  }
}

variable "target_database_name" {
  description = "Target database name"
  type        = string
  default     = null
  validation {
    condition     = var.target_database_name == null || length(var.target_database_name) > 0
    error_message = "target_database_name must be null or non-empty."
  }
}

variable "target_ssl_mode" {
  description = "SSL mode for the target endpoint: none, require, verify-ca, verify-full"
  type        = string
  default     = "verify-full"
  validation {
    condition     = contains(["none", "require", "verify-ca", "verify-full"], var.target_ssl_mode)
    error_message = "ssl_mode must be one of none, require, verify-ca, verify-full."
  }
}

variable "target_certificate_arn" {
  description = "DMS certificate ARN used to verify the target endpoint (required for verify-ca/verify-full)"
  type        = string
  default     = null
  validation {
    condition     = var.target_certificate_arn == null || can(regex("^arn:aws[a-z-]*:dms:", var.target_certificate_arn))
    error_message = "target_certificate_arn must be a DMS certificate ARN."
  }
}

variable "target_secrets_manager_arn" {
  description = "Secrets Manager secret ARN holding the target connection credentials"
  type        = string
  sensitive   = true
  validation {
    condition     = can(regex("^arn:aws[a-z-]*:secretsmanager:", var.target_secrets_manager_arn))
    error_message = "target_secrets_manager_arn must be a Secrets Manager secret ARN."
  }
}

variable "target_extra_connection_attributes" {
  description = "Extra connection attributes for the target endpoint"
  type        = string
  default     = null
  validation {
    condition     = var.target_extra_connection_attributes == null || length(var.target_extra_connection_attributes) > 0
    error_message = "target_extra_connection_attributes must be null or non-empty."
  }
}

variable "secrets_manager_access_role_arn" {
  description = "IAM role ARN DMS assumes to read the endpoint secrets"
  type        = string
  sensitive   = true
  validation {
    condition     = can(regex("^arn:aws[a-z-]*:iam::[0-9]{12}:role/", var.secrets_manager_access_role_arn))
    error_message = "secrets_manager_access_role_arn must be an IAM role ARN."
  }
}

variable "create_s3_endpoint" {
  description = "Create an S3 target endpoint"
  type        = bool
  default     = false
}

variable "s3_bucket_name" {
  description = "S3 bucket name for the S3 endpoint"
  type        = string
  default     = ""
  validation {
    condition     = var.s3_bucket_name == "" || can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.s3_bucket_name))
    error_message = "s3_bucket_name must be a valid S3 bucket name."
  }
}

variable "s3_bucket_folder" {
  description = "Folder prefix within the S3 bucket"
  type        = string
  default     = null
  validation {
    condition     = var.s3_bucket_folder == null || length(var.s3_bucket_folder) > 0
    error_message = "s3_bucket_folder must be null or non-empty."
  }
}

variable "s3_expected_bucket_owner" {
  description = "Account ID expected to own the S3 bucket (prevents bucket sniping)"
  type        = string
  default     = null
  validation {
    condition     = var.s3_expected_bucket_owner == null || can(regex("^[0-9]{12}$", var.s3_expected_bucket_owner))
    error_message = "s3_expected_bucket_owner must be a 12 digit account ID."
  }
}

variable "s3_service_access_role_arn" {
  description = "IAM role ARN DMS assumes to write to the S3 bucket"
  type        = string
  default     = ""
  validation {
    condition     = var.s3_service_access_role_arn == "" || can(regex("^arn:aws[a-z-]*:iam::[0-9]{12}:role/", var.s3_service_access_role_arn))
    error_message = "s3_service_access_role_arn must be an IAM role ARN."
  }
}

variable "s3_encryption_mode" {
  description = "Server side encryption mode for S3 objects: SSE_S3 or SSE_KMS"
  type        = string
  default     = "SSE_KMS"
  validation {
    condition     = contains(["SSE_S3", "SSE_KMS"], var.s3_encryption_mode)
    error_message = "s3_encryption_mode must be SSE_S3 or SSE_KMS."
  }
}

variable "s3_canned_acl_for_objects" {
  description = "Canned ACL applied to objects written by DMS"
  type        = string
  default     = "private"
  validation {
    condition     = contains(["none", "private", "bucket-owner-read", "bucket-owner-full-control"], var.s3_canned_acl_for_objects)
    error_message = "s3_canned_acl_for_objects must be a non-public canned ACL."
  }
}

variable "s3_ssl_mode" {
  description = "SSL mode for the S3 endpoint"
  type        = string
  default     = null
  validation {
    condition     = var.s3_ssl_mode == null || contains(["none", "require", "verify-ca", "verify-full"], var.s3_ssl_mode)
    error_message = "s3_ssl_mode must be one of none, require, verify-ca, verify-full."
  }
}

variable "s3_data_format" {
  description = "Output format for S3 objects: csv or parquet"
  type        = string
  default     = "parquet"
  validation {
    condition     = contains(["csv", "parquet"], var.s3_data_format)
    error_message = "s3_data_format must be csv or parquet."
  }
}

variable "s3_compression_type" {
  description = "Compression for S3 objects: GZIP or NONE"
  type        = string
  default     = "GZIP"
  validation {
    condition     = contains(["GZIP", "NONE"], var.s3_compression_type)
    error_message = "s3_compression_type must be GZIP or NONE."
  }
}

variable "migration_type" {
  description = "Migration type: full-load, cdc, full-load-and-cdc"
  type        = string
  default     = "full-load-and-cdc"
  validation {
    condition     = contains(["full-load", "cdc", "full-load-and-cdc"], var.migration_type)
    error_message = "migration_type must be full-load, cdc or full-load-and-cdc."
  }
}

variable "table_mappings" {
  description = "JSON table mapping rules"
  type        = string
  validation {
    condition     = can(jsondecode(var.table_mappings))
    error_message = "table_mappings must be valid JSON."
  }
}

variable "replication_task_settings" {
  description = "JSON task settings; when null a default with CloudWatch logging and validation enabled is used"
  type        = string
  default     = null

  validation {
    condition     = var.replication_task_settings == null || can(jsondecode(var.replication_task_settings))
    error_message = "replication_task_settings must be valid JSON."
  }
}

variable "enable_task_logging" {
  description = "Enable CloudWatch logging for the replication task (used by the default settings)"
  type        = bool
  default     = true
}

variable "start_replication_task" {
  description = "Start the replication task/config once created"
  type        = bool
  default     = false
}

variable "create_serverless" {
  description = "Create a DMS Serverless replication config"
  type        = bool
  default     = false
}

variable "serverless_min_capacity_units" {
  description = "Minimum DMS capacity units for serverless replication"
  type        = number
  default     = 1
  validation {
    condition     = contains([1, 2, 4, 8, 16, 32, 64, 128, 192, 256, 384], var.serverless_min_capacity_units)
    error_message = "serverless_min_capacity_units must be a valid DCU value."
  }
}

variable "serverless_max_capacity_units" {
  description = "Maximum DMS capacity units for serverless replication"
  type        = number
  default     = 4
  validation {
    condition     = contains([1, 2, 4, 8, 16, 32, 64, 128, 192, 256, 384], var.serverless_max_capacity_units)
    error_message = "serverless_max_capacity_units must be a valid DCU value."
  }
}
