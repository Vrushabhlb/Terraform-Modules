output "public_subnets_ids" {
    value = aws_instance.public[*].id
}

output "private_subnets_ids" {
    value = aws_instance.private[*].id
}