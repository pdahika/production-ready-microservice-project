terraform {
  backend "s3" {
    bucket         = "damini-s3-demo-bucket"              #change this
    key            = "prod/infra/terraform.tfstate"       #change this
    region         = "ap-south-1"                          #change this
    dynamodb_table = "terraform-locks"                     #change this
    encrypt        = true
  }
}
