terraform {
  required_version = ">= 1.6"
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = "~> 4.0" }
  }
  # Partial config; supplied with: terraform init -backend-config="key=<env>.tfstate"
  backend "azurerm" {
    resource_group_name  = "rg-tfstate-shared"
    storage_account_name = "sttfstatedavidmessias"
    container_name       = "tfstate"
    use_azuread_auth     = true
    use_oidc             = true
  }
}

provider "azurerm" {
  features {}
  storage_use_azuread = true
}

data "azurerm_client_config" "current" {}

resource "azurerm_resource_group" "this" {
  name     = "rg-nextjs-${var.environment}"
  location = var.location
}

module "static_web_app" {
  source              = "./modules/static_web_app"
  name                = "swa-nextjs-${var.environment}"
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
}

module "key_vault" {
  source               = "./modules/key_vault"
  name                 = "kv-nextjs-${var.environment}"
  location             = var.location
  resource_group_name  = azurerm_resource_group.this.name
  tenant_id            = data.azurerm_client_config.current.tenant_id
  reader_principal_ids = [module.static_web_app.principal_id]
}
