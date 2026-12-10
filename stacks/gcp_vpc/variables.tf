variable "name" {
  description = "Name of the VPC network."
  type        = string
  default     = "sld-vpc"
}

variable "region" {
  description = "Region of the subnet."
  type        = string
  default     = "europe-west1"
}

variable "subnet_cidr" {
  description = "IPv4 range of the subnet."
  type        = string
  default     = "10.10.0.0/24"
}
