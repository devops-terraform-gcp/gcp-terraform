output "enabled_apis" {
  description = "List of enabled Google APIs"
  value       = [for service in google_project_service.enabled_apis : service.service]
}

output "project_id" {
  description = "The GCP project ID"
  value       = var.project_id
}
