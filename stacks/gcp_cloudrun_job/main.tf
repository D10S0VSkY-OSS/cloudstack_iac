resource "google_cloud_run_v2_job" "hello" {
  name                = var.name
  location            = var.region
  deletion_protection = false

  template {
    task_count = 1

    template {
      service_account = var.service_account
      max_retries     = 0

      containers {
        image = "us-docker.pkg.dev/cloudrun/container/job"
      }
    }
  }
}
