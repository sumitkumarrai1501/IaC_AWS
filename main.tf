resource "aws_s3_bucket" "besantdemo" {
	bucket = "sivabesanttest23679"
tags = {
	name = "demobucket"
 }
}



resource "aws_iam_user" "devops_user" {
  name = "devops-user-siva"

  tags = {
    Environment = "Dev"
    Team        = "DevOps"
  }
}


resource "aws_instance" "free_tier_ec2" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"

  tags = {
    Name = "terraform-free-ec2"
  }
}


resource "aws_s3_bucket" "free_bucket" {
  bucket = "terraform-free-tier-demo-bucket-12345"

  tags = {
    Name = "terraform-demo-bucket"
  }
}


resource "aws_s3_bucket" "demo_bucket" {
  bucket = "terraform-free-tier-demo-bucket-12345"
}



resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.demo_bucket.id
  key          = "index.html"
  source       = "C:/Users/sumit/OneDrive/Documents/Sumit-BhargavPrem/AWS Training/EC2PemKeyandIndexhtmlfile/index.html"
  content_type = "text/html"
}
