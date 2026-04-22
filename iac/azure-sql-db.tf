resource "azurerm_mssql_server" "sql_server" {
  location = var.location2
  name = "ju-masternet-dev-eus-sqlserver"
  resource_group_name = azurerm_resource_group.my-ju-masternet-dev-eus-rg.name
  version = "12.0"
  administrator_login = "nuadmin"
  administrator_login_password = var.sql_pass

  tags = { 

    environment = var.env_id
    src = var.src_key

   }
}

resource "azurerm_mssql_database" "db" {
  name = "ju-masternet-dev-eus-db"
  server_id = azurerm_mssql_server.sql_server.id
  collation = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb = 10
  sku_name = "S1"
  zone_redundant = false

  lifecycle {
    prevent_destroy = false

  }

  tags = { 
    environment = var.env_id
    src = var.src_key
   }


}

 resource "azurerm_mssql_firewall_rule" "sql-rule"{
 end_ip_address = "0.0.0.0"
 start_ip_address = "0.0.0.0"
 server_id = azurerm_mssql_server.sql_server.id
 name = "ju-masternet-dev-eus-sqlserver-rule"
 }