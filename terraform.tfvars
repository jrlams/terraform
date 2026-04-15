# Informations générales
project_id = "projet-gcp-id" 
region     = "europe-west1"      

# Configuration Réseau
router_name     = "main-router"
subnetwork_name = "app-subnetwork"
cidr_range      = "10.0.1.0/24"
router_nat_name = "app-nat-gateway" 

# Configuration Base de données
db_instance_name = "production-db-instance"
db_type          = "db-f1-micro"
db_password      = "P@ssw0rdjames!" 

# Configuration Storage
bucket_name = "bucket_test"

# Configuration Compute & Service Account
account_id        = "app-service-account"
instance_template = "web-app-template-v1"
machine_type      = "e2-micro"