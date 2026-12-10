variable "name" {
  description = "Name of the function."
  type        = string
  default     = "hello-python"
}

variable "region" {
  description = "Region to deploy to."
  type        = string
  default     = "europe-west1"
}

variable "service_account" {
  description = "Email of the runtime service account (the deployer needs Service Account User on it)."
  type        = string
}
