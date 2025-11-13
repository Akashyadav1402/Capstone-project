#output "public_tg_arn" {
 # value = aws_lb_target_group.public_tg.arn
#}

output "private_tg_arn" {
  value = aws_lb_target_group.private_tg.arn
}

output "alb_dns_name" {
  description = "The public DNS name of the Application Load Balancer"
  value       = aws_lb.public_alb.dns_name
}

