# Example terraform.tfvars
# Copy this file to terraform.tfvars and fill in your values

project_id       = "gcp-terraform-env"
region           = "us-central1"
# credentials_file = "../gcp-terraform-env-6a63398ebb87.json"

# Customize which APIs to enable (or use the defaults)
enabled_apis = [
  "cloudresourcemanager.googleapis.com",
  "compute.googleapis.com",
  "container.googleapis.com",
  "iam.googleapis.com",
  "storage-api.googleapis.com",
  "cloudfunctions.googleapis.com",
  "cloudbuild.googleapis.com",
  "run.googleapis.com",
  "bigquery.googleapis.com",
  "dataflow.googleapis.com",
]
