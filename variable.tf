# Variable for the GCP project ID
variable "gcp_project_id" {
  description = "The ID of the GCP project"
  type        = string
}

# Variable for the GCP region
variable "gcp_region" {
  description = "The region where resources will be created"
  type        = string
  default     = "us-central1"
}

# Variable for the machine type
variable "instance_machine_type" {
  description = "The machine type for the instance"
  type        = string
  default     = "e2-micro"
}