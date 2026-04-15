

resource "google_project_service" "gcp_services" {
  for_each = toset(var.gcp_apis)
  project = var.project_id
  service = each.key
  
}