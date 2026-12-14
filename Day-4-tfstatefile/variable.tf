variable  "vpc_cidr" {
    default = "10.0.0.0/16"
    type = string
}
variable "vpc_name" {
    default = "Ahmad_VPC"
    type = string
}
variable "availability_zone1" {
    default ="us-west-2a"
    type = string
}
variable "availability_zone2" {
    default ="us-west-2b"
    type = string
}
variable "subnet_cidr" {
    default = "10.0.0.0/24"
    type = string
}
variable "subnet_Public_name" {
    default = "Ahmad_Public_Subnet"
    type = string
}
variable "subnet_Private_name" {
    default = "Ahmad_Private_Subnet"
    type = string
}
variable "ami_id" {
    default = "ami-0a2eca9ccbfc264a8"
    type = string
}
variable "public_instance_name" {
    default = "Ahmad_Public_Instance"
    type = string
}
variable "private_instance_name" {
    default = "Ahmad_Private_Instance"
    type = string
}