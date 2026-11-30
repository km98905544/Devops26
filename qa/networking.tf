resource "aws_security_group" "terraform_test_sg" {
  name        = "terraform_test_sg"
  description = "Security group for public instances"
  vpc_id      = aws_vpc.terraform_test_vpc.id

  # Dynamic Egress Rules
  dynamic "egress" {
    for_each = var.security_group_rules.egress
    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
    }
  }

  # Dynamic Ingress Rules
  dynamic "ingress" {
    for_each = var.security_group_rules.ingress
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }
}
