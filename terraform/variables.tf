variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region"
  type        = string
  default     = "us-central1"
}

# variable "credentials_file" {
#   description = "Path to the GCP service account credentials JSON file"
#   type        = string
#   default     = "../gcp-terraform-env-6a63398ebb87.json"
# }

variable "enabled_apis" {
  description = "List of Google APIs to enable"
  type        = list(string)
  default = [
    "compute.googleapis.com",              # Compute Engine API
    "container.googleapis.com",            # Kubernetes Engine API
    "cloudresourcemanager.googleapis.com", # Cloud Resource Manager API
    "iam.googleapis.com",                  # Identity and Access Management API
    "storage-api.googleapis.com",          # Cloud Storage API
    "cloudfunctions.googleapis.com",       # Cloud Functions API
    "cloudbuild.googleapis.com",           # Cloud Build API
    "cloudrun.googleapis.com",             # Cloud Run API
    "bigquery.googleapis.com",             # BigQuery API
    "dataflow.googleapis.com",             # Dataflow API
  ]
}
