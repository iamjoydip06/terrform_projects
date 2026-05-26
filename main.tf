provider "aws" {
    region = "us-east-1"
}

resource "aws_instance" "terraform_project_latest" {
    ami = "ami-0236922087fa98b6e"
    instance_type = "t2.micro"
    key_name = "terraform_project"
    tags = {
        Name = "terraform_project_latest"
        Env = "dev"
    }
}

resource "aws_s3_bucket" "terraform_project" {
    bucket = "my-tf-terraform-bucket-0611"
    tags = {
        env = "prod"
    }
}