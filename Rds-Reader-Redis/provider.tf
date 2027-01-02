terraform {
  required_providers {
    random = {
      source = "hashicorp/random"
    }
  }
}
provider "aws" {
  region = var.region
}
variable "name" {
  type    = string
  default = "myapp"
}