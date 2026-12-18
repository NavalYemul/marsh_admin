
resource "databricks_notebook" "terraform_demo" {
  path     = "/Shared/Terraform-Demo"
  language = "PYTHON"

  content_base64 = base64encode(<<-EOT
    # Databricks notebook created using Terraform

    print("Hello from Terraform!")

    print("This notebook was deployed using:")
    print("VS Code + Terraform + OAuth M2M")
  EOT
  )
}
