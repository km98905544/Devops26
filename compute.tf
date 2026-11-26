# Get the latest Amazon Linux 2 AMI
data "aws_ami" "server_ami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "owner-alias"
    values = ["amazon"]
  }

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm*-x86_64-gp2"]
  }
}

# Create EC2 Instances
resource "aws_instance" "terraform_test_ec2" {
  count         = var.instance_count
  instance_type = var.instance_type
  ami           = data.aws_ami.server_ami.id
  key_name      = var.instance_key_name

  tags = merge(var.instance_tags, {
    Name = "terraform_test_ec2_${count.index}"
  })


  vpc_security_group_ids = [
    aws_security_group.terraform_test_sg.id
  ]

  # Reference subnet from networking.tf
  subnet_id = aws_subnet.terraform_public_test_subnet.id

  root_block_device {
    volume_size = var.vol_size
  }
}

output "instance_info" {
  value = {
    instance_ids = aws_instance.terraform_test_ec2[*].id
    public_ips   = aws_instance.terraform_test_ec2[*].public_ip
  }
}
