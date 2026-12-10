data "google_client_config" "current" {}

data "archive_file" "source" {
  type        = "zip"
  source_dir  = "${path.module}/src"
  output_path = "${path.module}/.build/source.zip"
}

# Holds the zipped source for the build; private and emptied on destroy.
resource "google_storage_bucket" "source" {
  name                        = "${data.google_client_config.current.project}-${var.name}-src"
  location                    = var.region
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = true
}

# The hash in the name makes a source change redeploy the function.
resource "google_storage_bucket_object" "source" {
  name   = "source-${data.archive_file.source.output_md5}.zip"
  bucket = google_storage_bucket.source.name
  source = data.archive_file.source.output_path
}

resource "google_cloudfunctions2_function" "hello" {
  name     = var.name
  location = var.region

  build_config {
    runtime     = "python312"
    entry_point = "hello"
    source {
      storage_source {
        bucket = google_storage_bucket.source.name
        object = google_storage_bucket_object.source.name
      }
    }
  }

  # Scales to zero: no cost while idle.
  service_config {
    min_instance_count    = 0
    max_instance_count    = 1
    available_memory      = "256M"
    service_account_email = var.service_account
  }
}
