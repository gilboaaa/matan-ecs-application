variable "region" { type = string }
variable "vpc_id" { type = string }

variable "private_subnets" {
  type = list(string)
  description = "Private subnets for ECS tasks"
}

variable "public_subnets" {
  type = list(string)
  description = "Public subnets for ALB"
}

variable "app_image" {
  type        = string
  description = "ECR image URI for the Node app"
}

variable "prom_image" {
  type        = string
  description = "ECR image URI for Prometheus"
}

variable "allow_prometheus_cidr" {
  type        = string
  default     = "0.0.0.0/32" # החלף ל-IP שלך
  description = "CIDR allowed to access Prometheus UI (9090)"
}
