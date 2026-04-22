resource "azurerm_resource_group" "my-ju-masternet-dev-eus-rg"{
  location = var.location
  name = "ju-masternet-dev-eus-rg"

  tags = { 
    environment = var.env_id
    src = var.src_key
   }
}
