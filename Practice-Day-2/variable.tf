variable "Vpc-CIDR" {
  default = "10.0.0.0/16"
  type    = string
}

variable "Vpc-Name" {
  default = "MSFA_vpc"
  type    = string
}

variable "S3-Bucket-Name" {
  default = "mfas-enterprises-998877"
  type    = string
}

variable "S3-Bucket-ACL" {
  default = "private"
  type    = string
}