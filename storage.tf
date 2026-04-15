
resource "google_storage_bucket" "main-storage-bucket" {
  name     = "${var.bucket_name}-${var.project_id}"
  location = var.region         
  
}