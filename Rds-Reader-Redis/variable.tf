variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "vpc_name" {
    type = string
    default = "mfsa-vpc"
}
variable "availability_zone1" {
    type = string
    default = "ap-south-1a"
}
variable "availability_zone2" {
    type = string
    default = "ap-south-1b"
}
variable "public_subnet1_cidr" {
    type = string
    default = "10.0.0.0/24"
}
variable "public_subnet2_cidr" {
    type = string
    default = "10.0.1.0/24"
}
variable "subnet_Public-1_name" {
    type = string
    default = "MFSA-Public-Subnet-1"
}
variable "subnet_Public-2_name" {
    type = string
    default = "MFSA-Public-Subnet-2"
}
variable "my_ip_cidr" {
  description = "Your public IP as x.x.x.x/32 for MySQL access. Empty keeps the database private."
  type        = string
  default     = ""
}