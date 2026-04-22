variable "env_id"{
    type = string
    description = "environment"
    default = "dev"
}

variable "sql_pass" {
  type = string
  description = "The Sql Server Password"
}
variable "location" {
  type = string
  description = "resource Location"
  default = "East US"
}

variable "location2" {
  type = string
  description = "resource Location"
  default = "East US 2"
}
variable "src_key" {
  type = string
  description = "infrastructure Soruce"
  default = "terraform"
}
variable "subscription_id" {
  type = string
  description = "azure subcription id"
  default = "3d468484-15be-4508-9186-f7b03a9ac1c9"
}