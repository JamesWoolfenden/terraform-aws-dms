resource "aws_dms_replication_subnet_group" "examplea" {
  replication_subnet_group_id          = var.name
  replication_subnet_group_description = "DMS replication subnet group for ${var.name}"
  subnet_ids                           = var.subnet_ids
  tags                                 = var.common_tags
}
