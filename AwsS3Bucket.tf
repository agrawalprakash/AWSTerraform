terraform {
    required_providers {
      aws = {
         source = "hashicorp/aws"
         version = "4.33.0"
      }
    }
}

provider "aws" {

    region = "us-east-1"

}

resource "aws_s3_bucket" "b1" {

    bucket = "tf-test-bucket"
      acl = "private"

    tags = {
       Name = "My bucket"
       Environment = "Dev"
    }

    versioning {

        enabled = true
    }

}