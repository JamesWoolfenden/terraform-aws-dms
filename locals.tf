locals {
  replication_task_settings = var.replication_task_settings != null ? var.replication_task_settings : jsonencode({
    Logging = {
      EnableLogging = var.enable_task_logging
    }
    ValidationSettings = {
      EnableValidation = true
    }
  })
}
