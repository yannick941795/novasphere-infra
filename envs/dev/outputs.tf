output "application_url" {
  description = "URL HTTP de NovaSphere dev, servie par le load balancer."
  value       = "http://${module.web.alb_dns_name}/"
}
