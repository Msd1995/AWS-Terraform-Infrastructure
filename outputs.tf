# VPC ID
output "vpc_id" {
  value = aws_vpc.main.id
}

# Public Subnet ID
output "public_subnet_id" {
  value = aws_subnet.public.id
}

# Private Subnet ID
output "private_subnet_id" {
  value = aws_subnet.private.id
}

# Internet Gateway ID
output "internet_gateway_id" {
  value = aws_internet_gateway.igw.id
}

# EC2 Instance ID
output "ec2_instance_id" {
  value = aws_instance.web_server.id
}

# EC2 Public IP
output "ec2_public_ip" {
  value = aws_instance.web_server.public_ip
}

# EC2 Private IP
output "ec2_private_ip" {
  value = aws_instance.web_server.private_ip
}