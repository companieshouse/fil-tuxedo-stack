terraform {
  required_version = ">= 1.3"

  backend "s3" {}

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    cloudinit = {
      source  = "hashicorp/cloudinit"
      version = "2.4.1"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "5.14.0"
    }
  }
}

provider "aws" {
  region = var.region
}

####################################################################################################
## S3 access logging
####################################################################################################

module "s3_access_logging" {
  source = "git@github.com:companieshouse/terraform-modules//aws/s3_access_logging?ref=tags/1.0.363"

  count = local.ef_presenter_data_count

  aws_account           = var.aws_account
  aws_region            = var.region
  source_s3_bucket_name = local.ef_presenter_data_bucket_name
}
