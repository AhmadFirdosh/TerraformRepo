variable "region" {
  type        = string
  default     = ""
}
variable  "vpc_cidr" {
    default = ""
    type = string
}
variable "vpc_name" {
    default = ""
    type = string
}
variable "availability_zone1" {
    default =""
    type = string
}
variable "availability_zone2" {
    default =""
    type = string
}
variable "Public_subnet_cidr" {
    default = ""
    type = string
}
variable "Private_subnet_cidr" {
    default = ""
    type = string
}
variable "subnet_Public_name" {
    default = ""
    type = string
}
variable "subnet_Private_name" {
    default = ""
    type = string
}