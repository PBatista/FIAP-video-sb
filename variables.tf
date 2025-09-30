variable "resource_group_name" {
  description = "Resource Group existente onde o Service Bus será criado"
  type        = string
  default     = "fiap-video-rg"
}

variable "location" {
  description = "Região do Azure"
  type        = string
  default     = "Brazil South"
}

variable "sb_namespace_name" {
  description = "Nome do namespace do Service Bus (globalmente único)"
  type        = string
  default     = "fiapvideosb"
}

variable "sb_queue_name" {
  description = "Nome da fila padrão"
  type        = string
  default     = "video-jobs"
}

variable "enable_zone_redundancy" {
  description = "Habilita redundância por zona (disponível em regiões suportadas)"
  type        = bool
  default     = false
}

variable "sku" {
  description = "SKU do Service Bus: Basic, Standard ou Premium"
  type        = string
  default     = "Standard"
}
