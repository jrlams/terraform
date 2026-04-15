variable "project_id" {
  description = "le project id de gcp ou seront créés les ressources"
  type        = string
  default = "azertyjrl-fakeid"
}

variable "region" {
  description = "region Google Cloud  pour la creation des ressources "
  type        = string
  default     = "eu-west1"
}


################  VAriable pour les APIs ######################
variable "gcp_apis" {
  description = "Liste des APIs Google Cloud à activer"
  type        = list(string)
  default     = [ "compute.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "iam.googleapis.com",
    "cloudbilling.googleapis.com",
    "cloudapis.googleapis.com",
    "cloudbuild.googleapis.com",
    "cloudfunctions.googleapis.com",
    "cloudrun.googleapis.com",
    "cloudscheduler.googleapis.com",
    "cloudtasks.googleapis.com",
    "cloudsql.googleapis.com",
    "container.googleapis.com",
    "dns.googleapis.com",
    "servicemanagement.googleapis.com",
    "servicenetworking.googleapis.com",
    "sqladmin.googleapis.com",
    "storage-api.googleapis.com"]
}

#### Variable pour le nom du routeur

variable "router_name" {
  description = "Nom du routeur Google Cloud"
  type        = string
  
}

#### Variable pour le nom de la subnetwork

variable "subnetwork_name" {
  description = "Nom de la subnetwork Google Cloud"
  type        = string
  default     = "main-subnetwork"
  
}

variable "cidr_range" {
  description = "CIDR range pour la subnetwork"
  type        = string
  default     = "10.0.0.0/24"
  
}


### Variable pour le nom du NAT du routeur
variable "router_nat_name" {
  description = "Nom du NAT pour le routeur Google Cloud"
  type        = string
  default     = "main-router-nat"
  
}

### Variable pour le nom de l'instance de base de données
variable "db_instance_name" {
  description = "Nom de l'instance de base de données Google Cloud SQL"
  type        = string
  default     = "db-instance"
}

variable "db_type" {
  description = "Type de machine pour l'instance de base de données Google Cloud SQL"
  type        = string
  default     = "db-f1-micro"
  
}


### Variable pour le mot de passe de l'utilisateur de la base de données
variable "db_password" {
  description = "Mot de passe pour l'utilisateur de la base de données Google Cloud SQL"
  type        = string
  default     = "P@ssw0rdjames"
  sensitive   = true
}


######## Variable pour le nom du bucket de stockage
variable "bucket_name" {
  description = "Nom du bucket de stockage Google Cloud Storage"
  type        = string
}

### Variable pour le nom du compte de service
variable "account_id" {
  description = "ID du compte de service Google Cloud"
  type        = string

}


## Variable pour le nom du template d'instance de VM
variable "instance_template" {
  description = "Nom du template d'instance de VM Google Cloud"
  type        = string          

}

variable "machine_type" {
  description = "   Type de machine pour l'instance de VM Google Cloud"
  type        = string
}

