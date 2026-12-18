data "databricks_current_user" "me" {}

variable "schema_name" {
  description = "Name of the schema to create in the pankaj_terraform catalog"
  type        = string
  default     = "terraform_schema"
}

resource "databricks_schema" "this" {
  name         = var.schema_name
  catalog_name = "pankaj_terraform"
  comment      = "Schema created using Terraform"
}

output "authenticated_identity" {
  value = data.databricks_current_user.me.user_name
}

output "service_principal_home" {
  value = data.databricks_current_user.me.home
}

output "workspace_url" {
  value = data.databricks_current_user.me.workspace_url
}

output "created_schema" {
  value = "${databricks_schema.this.catalog_name}.${databricks_schema.this.name}"
}