terraform {
  required_version = ">= 1.5"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 6.0, < 8.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = ">= 2.4"
    }
  }
}

# The project comes from the runner's credentials (GOOGLE_PROJECT), never from this repo.
provider "google" {
  region = var.region
}
