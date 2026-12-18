terraform {
  required_version = ">= 1.0"
}

output "welcome_message" {
  value = "Hello! My first Terraform project for Databricks Administration."
}

output "platform" {
  value = "AWS Databricks"
}