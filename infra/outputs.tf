output "static_web_app_host" { value = module.static_web_app.default_host_name }
output "key_vault_uri" { value = module.key_vault.vault_uri }
output "static_web_app_api_key" {
  value     = module.static_web_app.api_key
  sensitive = true
}
