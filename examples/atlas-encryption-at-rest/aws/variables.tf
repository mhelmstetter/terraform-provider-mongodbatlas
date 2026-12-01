# mongo
variable "project_id" {
  type = string
}
variable "cloud_provider_access_name" {
  type    = string
  default = "AWS"
}
variable "public_key" {
  type = string
}
variable "private_key" {
  type = string
}
variable "enable_kms_key_rotation" {
  default = "true"
}
variable "mongodb_project_name" {

}
# aws
variable "access_key" {
  type = string
}
variable "secret_key" {
  type = string
}
variable "aws_region" {
  type = string
}

# encryption at rest
variable "customer_master_key" {
  description = "The customer master secret key for AWS Account"
  default     = ""
}

variable "atlas_region" {
  default     = "US_EAST_1"
  description = "Atlas Region"
}

variable "mongodbversion" {
  type        = string
  description = "The Major MongoDB Version"
}

variable "cloud_provider" {
  type        = string
  description = "The cloud provider to use, must be AWS, GCP or AZURE"
}
variable "region" {
  type        = string
  description = "MongoDB Atlas Cluster Region, must be a region for the provider given"
}
variable "cluster_name" {
  type        = string
  description = "The MongoDB Atlas Cluster Name"
}

