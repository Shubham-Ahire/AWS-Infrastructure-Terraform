output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_1" {
  value = aws_subnet.public1.id
}

output "public_subnet_2" {
  value = aws_subnet.public2.id
}

output "instance_1_public_ip" {
  value = aws_instance.webserver1.public_ip
}

output "instance_2_public_ip" {
  value = aws_instance.webserver2.public_ip
}

output "alb_dns" {
  value = aws_lb.alb.dns_name
}