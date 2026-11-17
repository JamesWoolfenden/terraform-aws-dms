variable "common_tags" {
  description = "This is to help you add tags to your cloud objects"
  type        = map(any)

  validation {
    condition     = length(var.common_tags) <= 50
    error_message = "common_tags can hold at most 50 tags (the AWS per-resource limit)."
  }
}

variable "name" {
  description = "Name prefix for the example DMS resources"
  type        = string

  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9-]{0,54}$", var.name))
    error_message = "name must start with a letter and contain only letters, digits and hyphens."
  }
}

variable "vpc_id" {
  description = "VPC to deploy DMS into"
  type        = string

  validation {
    condition     = can(regex("^vpc-", var.vpc_id))
    error_message = "vpc_id must start with vpc-."
  }
}

variable "source_certificate_arn" {
  description = "DMS certificate ARN used to verify the source database TLS certificate"
  type        = string
  default     = null

  validation {
    condition     = var.source_certificate_arn == null || can(regex("^arn:aws[a-z-]*:dms:", var.source_certificate_arn))
    error_message = "source_certificate_arn must be a DMS certificate ARN."
  }
}

variable "target_certificate_arn" {
  description = "DMS certificate ARN used to verify the target database TLS certificate"
  type        = string
  default     = null

  validation {
    condition     = var.target_certificate_arn == null || can(regex("^arn:aws[a-z-]*:dms:", var.target_certificate_arn))
    error_message = "target_certificate_arn must be a DMS certificate ARN."
  }
}
