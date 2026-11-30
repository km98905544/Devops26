variable "public_cidrs" {
  type = list(string)
  default = [
    "172.31.1.0/24",
    "172.31.3.0/24"
  ]
}

variable "private_cidrs" {
  type = list(string)
  default = [
    "172.31.2.0/24",
    "172.31.4.0/24"
  ]
}

variable "access_ip" {
  type        = string
  description = "IP address allowed to access the security group"
  default     = "0.0.0.0/0"

}

variable "cloud_env" {
  type        = string
  description = "Enter the Environment (dev/qa/prod)."
  default     = "dev"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "vol_size" {
  type    = number
  default = 8
}

variable "instance_key_name" {
  type    = string
  default = "ansi"
}

variable "instance_count" {
  type    = number
  default = 1
}

variable "instance_tags" {
  type = map(string)

  default = {
    Name        = "tf-instance"
    Environment = "development"
    Owner       = "DevOps-Team"
  }
}

variable "security_group_rules" {
  type = object({
    ingress = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
    egress = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  })
}


///-------------------

variable "bucket_name" {
  type        = string
  description = "Enter the S3 bucket name"
}

variable "region" {
  type = string
}
