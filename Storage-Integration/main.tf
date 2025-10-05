############################################################
# Terraform Providers Setup
############################################################

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.98.0"
    }
  }
}

############################################################
# AWS Provider
############################################################
provider "aws" {
  region = "us-east-2"
}

############################################################
# Snowflake Provider
############################################################
provider "snowflake" {
  organization_name = "NDUMARB"
  account_name      = "PM09637"
  user              = "vjugadda"              # your Snowflake login
  password          = "Kamarajugadda1990"     #  update password
  role              = "ACCOUNTADMIN"
}

############################################################
# Snowflake Storage Integration Resource
############################################################
resource "snowflake_storage_integration" "terraform_integration" {
  name              = var.integration_name
  type              = "EXTERNAL_STAGE"
  storage_provider  = "S3"
  enabled           = true

  # your existing IAM Role ARN and S3 location
  storage_aws_role_arn      = "arn:aws:iam::724772083883:role/Terraform"
  storage_allowed_locations = ["s3://terraform-vk-1990/raw/"]
}

############################################################
# Outputs
############################################################
output "storage_integration_name" {
  value = snowflake_storage_integration.terraform_integration.name
}

output "storage_integration_id" {
  value = snowflake_storage_integration.terraform_integration.id
}
