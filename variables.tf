variable "site_bucket_name" {
  type    = string
  default = "tdivelbiss-portfolio-site-bucket"
}

variable "aws_region" {
  type    = string
  default = "us-east-2"
}

variable "budget_alert_email" {
  description = "Email addresses to receive budget threshold alerts"
  type        = string
  default     = "thomasdivel@gmail.com"
}

variable "monthly_budget_limit" {
  description = "Monthly cost threshold in USD. Set with headroom above expected spend"
  type        = string
  default     = "20"
}
