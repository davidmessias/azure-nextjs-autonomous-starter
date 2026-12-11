terraform {
  required_version = ">= 1.6"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" }
  }
  # Partial config; supplied with: terraform init -backend-config="key=<env>.tfstate"
  backend "azurerm" {
    resource_group_name  = "shared-rg-tfstate"
    storage_account_name = "sttfstatedavidmessias"
    container_name       = "tfstate"
    use_azuread_auth     = true
    use_oidc             = true
  }
}

provider "azurerm" {
  features {}
  storage_use_azuread = true
  # The pipeline identity only has resource-group scope, so it cannot register providers.
  resource_provider_registrations = "none"
}

data "azurerm_client_config" "current" {}

locals {
  tags = {
    project     = "azure-nextjs-autonomous-starter"
    repository  = "davidmessias/azure-nextjs-autonomous-starter"
    managed-by  = "terraform"
    environment = var.environment
  }
}

# Created by infra/bootstrap.
data "azurerm_resource_group" "this" {
  name = "${var.environment}-rg-nextjs"
}

module "static_web_app" {
  source              = "./modules/static_web_app"
  name                = "${var.environment}-swa-nextjs"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.this.name
  tags                = local.tags
}

module "key_vault" {
  source               = "./modules/key_vault"
  name                 = "${var.environment}-kv-nextjs"
  location             = var.location
  resource_group_name  = data.azurerm_resource_group.this.name
  tenant_id            = data.azurerm_client_config.current.tenant_id
  reader_principal_ids = [module.static_web_app.principal_id]
  tags                 = local.tags
}
