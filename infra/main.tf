resource "google_cloud_run_v2_service" "clinic" {
  name                = var.service_name
  location            = var.region
  deletion_protection = false
  ingress             = "INGRESS_TRAFFIC_ALL"

  template {
    scaling {
      max_instance_count = 2
    }
    containers {
      image = var.image_uri
      ports {
        container_port = 8080
      }
      env {
        name  = "APP_ENV"
        value = "cloud-iac"
      }
      env {
        name  = "APP_VERSION"
        value = "s3-iac"
      }
    }
  }
}

resource "google_cloud_run_v2_service_iam_member" "public" {
  project  = var.project_id
  location = google_cloud_run_v2_service.clinic.location
  name     = google_cloud_run_v2_service.clinic.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}
