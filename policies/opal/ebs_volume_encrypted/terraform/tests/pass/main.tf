resource "aws_ebs_volume" "good" {
  availability_zone = "us-east-1a"
  size              = 10
  encrypted         = true
}
