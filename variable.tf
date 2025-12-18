variable "region" {
  default = "us-west-1"
}

variable "az1" {
    default = "us-west-1a"
  
}

variable "az2" {
    default = "us-west-1c"
  
}

variable "vpc_cidr" {
    default = "10.0.0.0/16"
  
}

variable "private_cidr" {
    default = "10.0.0.0/20"
  
}

variable "pri_cidr" {
  default = "10.0.16.0/20" 
}

variable "public_cidr" {
    default = "10.0.32.0/20"
  
}

variable "project_name" {
    default = "PROJECT"
  
}

variable "igw_cidr" {
    default = "0.0.0.0/0"
  
}

variable "ami" {
    default = "ami-0623300d1b7caee89"
  
}

variable "instance_type" {
    default = "t2.micro"
  
}

variable "key" {
    default = "N. California"
  
}