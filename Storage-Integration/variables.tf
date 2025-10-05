############################################################
# Variable Declarations
############################################################

variable "integration_name" {
  description = "Name of the Snowflake Storage Integration"
  type        = string
  default     = "terraform_integration_test"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"
}

variable "bucket_name" {
  description = "S3 bucket name"
  type        = string
  default     = "terraform-vk-1990"
}

variable "prefix" {
  description = "S3 prefix or folder path"
  type        = string
  default     = "raw/"
}
