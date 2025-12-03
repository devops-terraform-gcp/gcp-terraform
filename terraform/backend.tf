terraform {
  backend "gcs" {
    bucket = "gcp-terraform-env-tfstate"
    prefix = "terraform/state"
  }
}
