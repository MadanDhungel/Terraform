variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string  
}

variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "public_subnets" {
    description = "The CIDR block for the public subnets"
    type        = list(string)
}

variable "private_subnets" {
  description = "The CIDR block for the private subnets"
  type        = list(string)
}

variable "public_subnets_az" {
  description = "The availability zones for the public subnets"
  type        = list(string)
}

variable "private_subnets_az" {
  description = "The availability zones for the private subnets"
  type        = list(string)
}