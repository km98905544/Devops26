
# 1. Create IAM Policy
resource "aws_iam_policy" "ec2_policy" {
  name        = "${var.cloud_env}_ec2_policy"
  path        = "/"
  description = "Policy to provide permissions to EC2 and S3"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ec2:Describe*",
          "s3:Get*"
        ]
        Resource = "*"
      }
    ]
  })
}

# 2. Create IAM Role
resource "aws_iam_role" "ec2_s3_access_role" {
  name               = "${var.cloud_env}-ec2-role"
  assume_role_policy = file("${path.module}/assumerolepolicy.json")
}

# 3. Create IAM Instance Profile
resource "aws_iam_instance_profile" "ec2_profile" {
  name = "${var.cloud_env}-ec2-role"
  role = aws_iam_role.ec2_s3_access_role.name
}

# 4. Attach IAM Policy to IAM Role
resource "aws_iam_role_policy_attachment" "ec2_policy_role" {
  role       = aws_iam_role.ec2_s3_access_role.name
  policy_arn = aws_iam_policy.ec2_policy.arn

  lifecycle {
    create_before_destroy = true
  }
}

