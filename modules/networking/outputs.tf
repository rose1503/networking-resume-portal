output "vpc_id" {
  description = "The ID of the main VPC"
  value       = aws_vpc.vpc.id
}

output "public_subnet_1_id" {
  description = "The ID of public subnet in us-east-1a"
  value       = aws_subnet.sub1.id
}

output "public_subnet_2_id" {
  description = "The ID of public subnet in us-east-1b"
  value       = aws_subnet.sub2.id
}

output "private_subnet_1_id" {
  description = "The ID of private subnet in us-east-1a"
  value       = aws_subnet.sub3.id
}

output "private_subnet_2_id" {
  description = "The ID of private subnet in us-east-1b"
  value       = aws_subnet.sub4.id
}
