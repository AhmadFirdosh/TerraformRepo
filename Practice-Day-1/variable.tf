variable "Vpc-CIDR" {
  default = "10.0.0.0/16"
  type    = string
}

variable "Vpc-Name" {
  default = "MSFA_vpc"
  type    = string
}

variable "Public-Subnet-CIDR" {
  default = "10.0.0.0/24"
  type    = string
}

variable "Availability-Zone" {
  default = "us-east-1a"
  type    = string
}

variable "Public-Subnet-Name" {
  default = "MSFA-pub-subnet"
  type    = string
}

variable "Private-Subnet-CIDR" {
  default = "10.0.1.0/24"
    type    = string
}

variable "Private-Subnet-Name" {
  default = "MSFA-pvt-subnet"
  type    = string
 }

variable "Igw-Name" {
  default = "MSFA-igw"
  type    = string
 }

variable "Nat-Eip-Name" {
  default = "MSFA-nat-eip"
  type    = string
 }

variable "Elastic-ip-Domain" {
  default = "vpc"
  type    = string
 }

variable "Nat-Gateway-Name" {
  default = "MSFA-nat-gate"
  type    = string
 }

variable "Public-RT-Cidr" {
  default = "0.0.0.0/0"
  type    = string
 }

variable "Public-RT-Name" {
  default = "MSFA-rt-pub"
  type    = string
}
variable "Private-RT-Name" {
  default = "MSFA-rt-pvt"
  type    = string
}
variable "Security-Group-Name" {
  default = "MSFA-Sg-1"
  type    = string
}
variable "Security-Group-Description" {
  default = "Security Group created using Terraform"
  type    = string
}
variable "Security-Group-Ingress-Description1" {
  default = "SSH access"
  type    = string
}
variable "ingress-protocol1" {
  default = "tcp"
  type    = string
}
variable "ingress-from-port1" {
  default = 22
  type    = number
}
variable "ingress-to-port1" {
  default = 22
  type    = number
}
variable "ingress-cidr-blocks1" {
  default = ["0.0.0.0/0"]
    type    = list(string)
}
variable "Security-Group-Ingress-Description2" {
  default = "HTTP access"
  type    = string
}
variable "ingress-protocol2" {
  default = "tcp"
  type    = string
}
variable "ingress-from-port2" {
  default = 80
  type    = number
}
variable "ingress-to-port2" {
  default = 80
  type    = number
}
variable "ingress-cidr-blocks2" {
  default = ["0.0.0.0/0"]
  type    = list(string)
}
variable "egress-protocol1" {
  default = "-1"
  type    = string
}
variable "egress-from-port1" {
  default = 0
  type    = number
}
variable "egress-to-port1" {
  default = 0
  type    = number
}
variable "Sg1-tags-Name" {
  default = "MSFA-Sg-1"
  type    = string
}
variable "Instance-Name" {
  default = "MSFA-Pub-server"
  type    = string
}
variable "Instance-AMI" {
  default = "ami-00be561c77abfcb70"
  type    = string
}
variable "Instance-Type" {
  default = "t3.micro"
  type    = string
}