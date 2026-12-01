

resource "mongodbatlas_cluster" "cluster" {

  project_id             = var.project_id
  name                   = var.cluster_name
  mongo_db_major_version = var.mongodbversion
  cluster_type           = "REPLICASET"
  replication_specs {
    num_shards = 1
    regions_config {
      region_name     = var.region
      electable_nodes = 3
      priority        = 7
      read_only_nodes = 0
    }
  }
  # Provider Settings "block"
  auto_scaling_disk_gb_enabled = true
  provider_name                = var.cloud_provider
  provider_instance_size_name  = "M10"
  
# Cloud backup
  cloud_backup = true
  pit_enabled             = false

  lifecycle {
    prevent_destroy = false
  }

  # Encryption needs to be turned on for the project before it can be enabled on the cluster
  depends_on = [mongodbatlas_encryption_at_rest.encrypt]
}
