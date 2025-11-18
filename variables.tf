variable "aws_region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "O CIDR da VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "O nome da VPC"
  type        = string
  default     = "terraform-vpc"
}

variable "public_subnet_1" {
  description = "O CIDR da public subnet 1"
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_1" {
  description = "O CIDR da private subnet 1"
  type        = string
  default     = "10.0.2.0/24"
}

variable "ami_id" {
  description = "O ID da AMI para a instancia EC2"
  type        = string
  default     = "ami-0ecb62995f68bb549"
  # Exemplo: Amazon Linux 2 na região us-east-1
}

variable "instance_type" {
  description = "O tipo da instancia EC2"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "O nome do par de chaves para acessar a instancia EC2"
  type        = string
  default     = "andre-terraform-key"

}