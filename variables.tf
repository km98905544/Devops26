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
default = "0.0.0.0/0"

}

