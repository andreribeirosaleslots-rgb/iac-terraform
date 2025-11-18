variable "vpc_cidr" {
    description = "The CIDR block for the VPC"
    type        = string
    default     = "10.0.0.0/16"
}

variable "vpc_name" {
    description = "The name of the VPC"
    type        = string
    default     = "terraform-vpc"
}

variable "public_subnet_1" {
    description = "The CIDR block for the public subnet 1"
    type        = string
  }

 
variable "private_subnet_1" {
        description = "The CIDR block for the private subnet 1"
        type        = string
        
}