variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "key_name" {
  description = "Key pair name to use for EC2"
  type        = string
  default     = "strapi-key"
}

variable "public_key_path" {
  description = "Path to public key file (~/.ssh/id_rsa.pub)"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "ami" {
  description = "AMI id for Amazon Linux 2 (may vary by region)"
  type        = string
  default     = "ami-0c02fb55956c7d316"
}

variable "instance_type" {
  description = "EC2 instance type (free tier)"
  type        = string
  default     = "t2.micro"
}
