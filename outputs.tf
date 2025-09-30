output "servicebus_namespace" {
  value = azurerm_servicebus_namespace.sb.name
}

output "servicebus_queue_name" {
  value = azurerm_servicebus_queue.queue.name
}

output "servicebus_sendlisten_connection_string" {
  value     = azurerm_servicebus_namespace_authorization_rule.sb_sas.primary_connection_string
  sensitive = true
}

output "servicebus_send_only_connection_string" {
  value     = azurerm_servicebus_namespace_authorization_rule.sb_send_only.primary_connection_string
  sensitive = true
}
