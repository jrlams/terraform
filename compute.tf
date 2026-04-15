


data "google_default_service_accounts" "default" {
  project = var.project_id
}

resource "google_compute_instance_from_template" "vm_instance" {
  name                     = "my-vm-instance"
  zone                     = "${var.region}-a"
  source_instance_template = var.instance_template

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-10"
    }
    auto_delete = true
  }

network_interface {
    network = google_compute_network.main_network.id
    subnetwork = google_compute_subnetwork.main_subnetwork.id
}

metadata_startup_script = abs(file("${path.module}/startup_script.sh"))


  service_account {
    email  = data.google_default_service_accounts.default.email
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }     
  
}


resource "google_compute_health_check" "vm_health_check" {
  name               = "vm-health-check"
  check_interval_sec = 5
  timeout_sec        = 5
  healthy_threshold  = 2
  unhealthy_threshold = 2

  tcp_health_check {
    port = 80
  }
}



resource "google_compute_instance_group_manager" "vm_instance_group_manager" {
  name               = "vm-instance-group-manager"
  base_instance_name = "vm-instance"
  zone               = "${var.region}-a"
  target_size        = 2

  version {
    instance_template = var.instance_template
  }

  auto_healing_policies {
    health_check      = google_compute_health_check.vm_health_check.id
    initial_delay_sec = 300
  } 
  
  named_port {
    name = "http"
    port = 80 
  }     
}

resource "google_compute_autoscaler" "vm_autoscaler" {
  name   = "vm-autoscaler"
  zone   = "${var.region}-a"
  target = google_compute_instance_group_manager.vm_instance_group_manager.id

  autoscaling_policy {
    max_replicas    = 5
    min_replicas    = 2
    cpu_utilization {
      target = 0.6
    }
  } 
  
}



resource "google_compute_global_address" "vm_global_address" {
  name = "vm-global-address"        
  
}

resource "google_compute_backend_service" "vm_backend_service" {
  name                  = "vm-backend-service"
  protocol              = "HTTP"
  load_balancing_scheme = "EXTERNAL"

  backend {
    group = google_compute_instance_group_manager.vm_instance_group_manager.instance_group
  }

  health_checks = [google_compute_health_check.vm_health_check.id]
  
}

resource "google_compute_url_map" "vm_url_map" {
  name            = "vm-url-map"
  default_service = google_compute_backend_service.vm_backend_service.id
  
}

resource "google_compute_target_http_proxy" "vm_http_proxy" {
  name    = "vm-http-proxy"
  url_map = google_compute_url_map.vm_url_map.id
  
}   

resource "google_compute_global_forwarding_rule" "vm_forwarding_rule" {
  name       = "vm-forwarding-rule"
  target     = google_compute_target_http_proxy.vm_http_proxy.id
  port_range = "80"
  ip_address = google_compute_global_address.vm_global_address.address
  
}       