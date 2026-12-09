resource "azurerm_redis_cache_access_policy" "redis_cache_access_policies" {
  for_each = var.redis_cache_access_policies

  name           = each.value.name
  permissions    = each.value.permissions
  redis_cache_id = each.value.redis_cache_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

