output "application_endpoint" {
  description = "The main public URL for the application"
  value       = module.alb.alb_dns_name
}
