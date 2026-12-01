terraform {
  backend "s3" {
    bucket         = "terraform-mdhindsa-day13-bucket"
    key            = "terraform/mdhindsa/day13/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock"
  }
}
