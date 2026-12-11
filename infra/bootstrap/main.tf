terraform {
  required_version = ">= 1.6"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" }
  }
}

provider "azurerm" {
  features {}
  storage_use_azuread = true
}

variable "location" {
  type    = string
  default = "eastus2"
}

locals {
  resource_group_name = "shared-rg-tfstate"
  tags = {
    project     = "azure-nextjs-autonomous-starter"
    repository  = "davidmessias/azure-nextjs-autonomous-starter"
    managed-by  = "terraform"
    environment = "shared"
  }
}

resource "azurerm_resource_group" "tfstate" {
  name     = local.resource_group_name
  location = var.location
  tags     = local.tags
}

data "azurerm_client_config" "current" {}

# Per-environment resource groups are created here so the Azure DevOps service
# connections can be scoped to them before any environment is deployed.
resource "azurerm_resource_group" "env" {
  for_each = toset(["dev", "test", "prd"])
  name     = "${each.key}-rg-nextjs"
  location = var.location
  tags     = merge(local.tags, { environment = each.key })
}

resource "azurerm_storage_account" "tfstate" {
  name                            = "sttfstatedavidmessias"
  resource_group_name             = azurerm_resource_group.tfstate.name
  location                        = azurerm_resource_group.tfstate.location
  account_tier                    = "Standard"
  account_replication_type        = "LRS"
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = false
  tags                            = local.tags
  blob_properties {
    versioning_enabled = true
  }
}

# Data-plane access is required to create the container and use the AAD-only backend.
resource "azurerm_role_assignment" "deployer_blob" {
  scope                = azurerm_storage_account.tfstate.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = data.azurerm_client_config.current.object_id
}

resource "azurerm_storage_container" "tfstate" {
  name                  = "tfstate"
  storage_account_id    = azurerm_storage_account.tfstate.id
  container_access_type = "private"
  depends_on            = [azurerm_role_assignment.deployer_blob]
}
