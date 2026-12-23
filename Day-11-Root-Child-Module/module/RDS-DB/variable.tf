variable "my_subnet_grp" {
    type = string
    default = ""  
}
variable "subnet-grp-name" {
   type = string
   default = ""
}
variable "rds_identifier" {
   type = string
   default = ""
}
variable "sql_engine_name" {
   type = string
   default = ""
}
variable "engine_version" {
   type = string
   default = ""
}
variable "instance_class" {
   type = string
   default = ""
}
variable "storage_allocated" {
   type = number
}
variable "db_name" {
   type = string
   default = ""
}
variable "storage_type" {
  type = string
  default = ""
}
variable "storage_encrypt" {
   type = bool
}
variable "user_name" {
   type = string
   default = ""
}
variable "password" {
    type = string
  default = ""
}
variable "rds_security_group_id" {
  type = string
}
variable "private_subnet_ids" {
  type = list(string)
}
variable "publicly_accessible" {
  type = bool
}
variable "multi-az" {
  type = bool
}
variable "deletion-protect" {
  type = bool
}
variable "backup-reten-period" {
  type = number 
}
variable "final-snap-skip" {
   type = bool
}