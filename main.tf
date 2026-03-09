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
