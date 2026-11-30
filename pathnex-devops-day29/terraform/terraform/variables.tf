
variable "aws_region" {
  default = "ap-south-1"
}

variable "instance_type" {
  default = "c5.xlarge"
}

variable "ami_id" {
  description = "Ubuntu 24.04 AMI ID for your AWS region"
  type        = string
}

variable "key_name" {
  default = "pathnex-key"
}

variable "public_key_path" {
  default = "../pathnex-key.pub"
}

variable "allowed_ssh_cidr" {
  description = "Your public IP in CIDR format"
  type        = string
}

variable "volume_size" {
  default = 20
}
