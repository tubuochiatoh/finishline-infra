terraform {
  backend "s3" {
    bucket         = "finishline-infra"
    key            = "prod/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "finishline-locks"
    encrypt        = true
  }
}