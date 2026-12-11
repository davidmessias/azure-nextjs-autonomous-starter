variable "environment" {
  type = string
  validation {
    condition     = contains(["dev", "test", "prd"], var.environment)
    error_message = "environment must be dev, test or prd."
  }
}

variable "location" {
  type    = string
  default = "germanywestcentral"
}
