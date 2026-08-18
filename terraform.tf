terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.5"

  backend "s3" {
    bucket       = "tdivelbiss-tf-state-bucket-386859042064-us-east-2-an"
    key          = "portfolio-site/terraform.tfstate"
    region       = "us-east-2"
    use_lockfile = true
    encrypt      = true
  }
}
