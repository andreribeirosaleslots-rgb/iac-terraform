output "instance_id" {
    description = "O id da instância EC2 criada"
    value       = aws_instance.ec2.id
}

output "public_ip" {
    description = "O IP público da instância EC2 criada"
    value       = aws_instance.ec2.public_ip
}

output "privada_ip" {
    description = "O IP privado da instância EC2 criada"
    value       = aws_instance.ec2.private_ip
}

output "instance_arn" {
    description = "O ARN da instância EC2 criada"
    value       = aws_instance.ec2.arn
}