# ------------------------------------------------------------------------------
# Terraform Configuration: AWS Provider Setup
# ------------------------------------------------------------------------------
# This file initializes Terraform and configures the AWS provider for your project.
# It demonstrates:
# - Specifying required providers
# - Declaring and configuring the AWS provider
# ------------------------------------------------------------------------------

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws" # Specifies the source for the AWS provider (HashiCorp registry)
      version = "= 6.72.0"
    }
  }
}

provider "aws" {
  region = "us-east-1" # AWS region where resources will be managed
}

# ------------------------------------------------------------------------------
# Notes:
# - Only one provider block should exist for a given provider in your configuration.
# - You can set AWS credentials via environment variables or a credentials file:
#   AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY
# - To use a different region, change the 'region' value in the provider block.
# - More information: https://registry.terraform.io/providers/hashicorp/aws/latest/docs
# ------------------------------------------------------------------------------
