resource "azurerm_storage_account" "this" {
  name                            = var.name
  resource_group_name             = var.resource_group_name
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = var.account_replication_type
  allow_nested_items_to_be_public = false
  access_tier                     = "Cold"
  tags                            = {
    "managed-by" = "Terraform"
  }
}

module "azure_role_assignment_bundle" {
  source           = "../azure_role_assignment_bundle"
  scope            = azurerm_storage_account.this.id
  role_assignments = var.rbac_role_assignments
}