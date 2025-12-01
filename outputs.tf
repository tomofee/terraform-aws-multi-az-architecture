output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnets" {
  value = [aws_subnet.public_a.id, aws_subnet.public_c.id]
}

output "private_subnets" {
  value = [aws_subnet.private_a.id, aws_subnet.private_c.id]
}

output "db_subnets" {
  value = [aws_subnet.db_a.id, aws_subnet.db_c.id]
}

output "nat_gateway_ids" {
  value = [aws_nat_gateway.nat_a.id, aws_nat_gateway.nat_c.id]
}

output "alb_dns_name" {
  value = aws_lb.app_alb.dns_name
}

output "app_sg_id" {
  value = aws_security_group.app_sg.id
}

output "asg_name" {
  value = aws_autoscaling_group.app_asg.name
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}

output "db_sg_id" {
  value = aws_security_group.db_sg.id
}
