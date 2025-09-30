resource_group_name = "fiap-video-rg"
location            = "Brazil South"

# IMPORTANTE: precisa ser único globalmente no Azure
sb_namespace_name   = "fiapvideosb"

sb_queue_name       = "video-jobs"
sku                 = "Standard"
enable_zone_redundancy = false
