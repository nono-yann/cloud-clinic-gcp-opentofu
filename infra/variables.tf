variable "project_id" {
  type = string
}

variable "region" {
  type    = string
  default = "europe-west1"
}

variable "service_name" {
  type    = string
  default = "cloud-clinic-iac"
}

variable "image_uri" {
  type = string
}
