variable "vpc_cidr_block" {
   type = string
   default = ""
}
variable "vpc_name" {
   type = string
   default = ""
}
variable "enable_dns_support" {
   type = bool
}
variable "enable_dns_hostnames" {
   type = bool
}
variable "public_subnet1_cidr" {
   type = string
   default = ""
}
variable "public_subnet2_cidr" {
   type = string
   default = ""
}
variable "private_subnet1_cidr" {
   type = string
   default = ""
}
variable "private_subnet2_cidr" {
  type = string
default = ""
}
variable "availability_zone1" {
   type = string
   default = ""
}
variable "availability_zone2" {
   type = string
   default = ""
}
variable "public_subnet_name1" {
   type = string
   default = ""
}
variable "public_subnet_name2" {
   type = string
   default = ""
}
variable "private_subnet_name1" {
   type = string
   default = ""
}
variable "private_subnet_name2" {
   type = string
   default = ""
}
variable "rds-sg-name" {
   type = string
   default = ""
}
variable "from-port" {
  type = number
  default = 3306
}
variable "db-sg-protocol1" {
   type = string
   default = "tcp"
}
variable "rds-sg-tag" {
   type = string
   default = ""
}