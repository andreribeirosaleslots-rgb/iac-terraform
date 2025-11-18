output "vpc_id" {
    description = "O id da vpc criada"
    value       = aws_vpc.main.id
  }

output "public_subnet_1_id" {
    description = "O id da public subnet 1 criada"
    value       = aws_subnet.public_1.id
    
  }

output "private_subnet_1_id" {
    description = "O id da private subnet 1 criada"
    value       = aws_subnet.private_1.id
    
  }

output "internet_gateway_id" {
    description = "O id do internet gateway criado"
    value       = aws_internet_gateway.igw.id
    
  }