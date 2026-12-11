variable "name" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }

resource "azurerm_static_web_app" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_tier            = "Free"
  sku_size            = "Free"

  identity {
    type = "SystemAssigned"
  }
}

output "id" { value = azurerm_static_web_app.this.id }
output "default_host_name" { value = azurerm_static_web_app.this.default_host_name }
output "principal_id" { value = azurerm_static_web_app.this.identity[0].principal_id }
output "api_key" {
  value     = azurerm_static_web_app.this.api_key
  sensitive = true
}
