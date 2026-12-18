terraform {
  required_version = "~>1.17.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.0.0"
    }
    awscc = {
      source  = "hashicorp/awscc"
      version = "1.75.0"
    }
  }

  backend "s3" {

    bucket       = "my-private-files-583372807556-us-east-1-an"
    key          = "tfstate-file/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}


