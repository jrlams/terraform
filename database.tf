resource "google_sql_database_instance" "db_instance" {
  name             = var.db_instance_name
  database_version = "POSTGRES_13"
  region           = var.region

  settings {
    tier = var.db_type

    ip_configuration {
      enable_private_path_for_google_cloud_services = true
      private_network = google_compute_network.main_network
      ipv4_enabled = false
    }
  }
}

resource "google_sql_database" "db" {
  name     = "mydatabase"
  instance = google_sql_database_instance.db_instance.name
  
}

resource "google_sql_user" "db_user" {
  name     = "dbuser"
  instance = google_sql_database_instance.db_instance.name
  password = var.db_password
  
}