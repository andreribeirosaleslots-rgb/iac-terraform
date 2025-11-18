variable "subnet_id" {
    description = "O id da subnet criada"
    type        = string
}

variable "sg_id" {
    description = "O id do security group criado"
    type        = string
}

variable "instance_type" {
    description = "O tipo da instancia EC2"
    type        = string
    default     = "t3.micro"
}

variable "ami_id" {
    description = "O ID da AMI para a instancia EC2"
    type        = string
    default     = "ami-0ecb62995f68bb549"
}

variable "key_name" {
    description = "O nome do par de chaves para acessar a instancia EC2"
    type        = string
    default     = "my-key-pair"
}

# REMOVA as variáveis "vpc_id", "public_key_path" e "private_key_path" 
# se não estiverem sendo usadas.