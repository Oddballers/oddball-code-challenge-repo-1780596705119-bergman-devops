terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Candidate   = "Josh"
    Role        = "Devops"
  }
}

# TODO: Create the following resources:
# - aws_vpc
# - aws_internet_gateway
# - 2 public subnets across different AZs
# - route table and associations
# - web security group
# - EC2 instance with user_data from user_data.sh.tpl

# Helpful data source for AZ selection
data "aws_availability_zones" "available" {
  state = "available"
}
