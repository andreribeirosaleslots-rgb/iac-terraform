output "sg_id" {
    description = "O id do security group criado"
    value       = aws_security_group.sg_name.id
}