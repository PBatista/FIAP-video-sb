terraform {
  required_version = ">= 1.4.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.75"
    }
  }

}

provider "azurerm" {
  features {}
}

# Se o RG já existe, você pode manter assim (sem recriar RG)
data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

resource "azurerm_servicebus_namespace" "sb" {
  name                = var.sb_namespace_name
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku                 = var.sku

  zone_redundant = var.enable_zone_redundancy
}

resource "azurerm_servicebus_queue" "queue" {
  name                = var.sb_queue_name
  namespace_id        = azurerm_servicebus_namespace.sb.id

  # Configurações úteis
  max_delivery_count  = 10
  lock_duration       = "PT30S"
  dead_lettering_on_message_expiration = true
  requires_session    = false
  enable_partitioning = true
}

# Regra SAS (Listen + Send) para pegar connection string de forma segura
resource "azurerm_servicebus_namespace_authorization_rule" "sb_sas" {
  name         = "sendlisten"
  namespace_id = azurerm_servicebus_namespace.sb.id
  listen       = true
  send         = true
  manage       = false
}

# (Opcional) Outra regra somente Send para o Worker
resource "azurerm_servicebus_namespace_authorization_rule" "sb_send_only" {
  name         = "send-only"
  namespace_id = azurerm_servicebus_namespace.sb.id
  listen       = false
  send         = true
  manage       = false
}
