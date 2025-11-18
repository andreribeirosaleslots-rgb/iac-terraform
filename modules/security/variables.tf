variable "vpc_id" {
    description = "O id da vpc que sera criada"
    type        = string
  
}

variable "sg_name" {
    description = "O nome do security group"
    type        = string
    default     = "terraform-sg"
}

variable "sg_description" {
    description = "A descricao do security group"
    type        = string
    default     = "Security group criado pelo Terraform"
}

variable "ingress_rules" {
    description = "Regras de ingresso para o security group"
    type        = list(object({
        from_port   = number
        to_port     = number
        protocol    = string
        cidr_blocks = list(string)
    }))
    default = [
  {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  },
  {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  },
  {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
]
  }

  variable "egress_rules" {
    description = "Regras de egresso para o security group"
    type        = list(object({
        from_port   = number
        to_port     = number
        protocol    = string
        cidr_blocks = list(string)
    }))
 default = [
  {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
]
    
}