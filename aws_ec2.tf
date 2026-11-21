resource "aws_instance" "ec2_web_server" {
  ami           = "ami-0add9dc62cfab3c11"
  instance_type = "t3.micro"
}
