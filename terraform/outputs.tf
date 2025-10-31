output "alb_dns_name" {
  value       = aws_lb.app.dns_name
  description = "Application Load Balancer DNS"
}

output "namespace" {
  value       = aws_service_discovery_private_dns_namespace.ns.name
  description = "Private DNS namespace for service discovery"
}

output "app_service_discovery_name" {
  value       = "app.${aws_service_discovery_private_dns_namespace.ns.name}"
  description = "DNS name Prometheus scrapes via DNS A records"
}
