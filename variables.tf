# variables.tf
variable "region" {
  default = "us-east-1"
}

variable "project_name" {
  default = "cloud-governance"
}

variable "environment" {
  default = "dev"
}

variable "business_hours_start" {
  default = "8"
}

variable "business_hours_end" {
  default = "18"
}

variable "alert_email" {
  description = "Email to receive alerts"
}