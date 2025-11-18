output "vpc_id" {
  description = "O id da vpc criada"
  value       = module.vpc.vpc_id
}

output "public_1" {
  description = "O id da public subnet 1 criada"
  value       = module.vpc.public_subnet_1_id
}

output "private_1" {
  description = "O id da private subnet 1 criada"
  value       = module.vpc.private_subnet_1_id
}

output "internet_gateway_id" {
  description = "O id do internet gateway criado"
  value       = module.vpc.internet_gateway_id
}

output "security_group_id" {
  description = "O id do security group criado"
  value       = module.security.sg_id
}

output "instance_id" {
  description = "O id da instancia EC2 criada"
  value       = module.ec2.instance_id
}

output "public_id" {
  description = "O IP público da instancia EC2 criada"
  value       = module.ec2.public_ip
}

output "instance_arn" {
  description = "O ARN da instancia EC2 criada"
  value       = module.ec2.instance_arn
}
