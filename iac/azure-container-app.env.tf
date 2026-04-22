resource "azurerm_container_app_environment" "app_env" {
  location = azurerm_resource_group.my-ju-masternet-dev-eus-rg.location
  name = "ju-masternet-dev-eus-acae"
  resource_group_name = azurerm_resource_group.my-ju-masternet-dev-eus-rg.name
  log_analytics_workspace_id = azurerm_log_analytics_workspace.my-ju-masternet-eus-law.id

  tags = { 
   environment = var.env_id 
   src = var.src_key
   }
}