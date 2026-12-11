variable "aws_region" {
  description = "AWS region for infrastructure"
  type        = string
  default     = "us-east-2"
}

variable "vpc_cidr" {
  description = "CIDR rage of the VPC"
  type        = string
  default     = "lab"
}

variable "project_name" {
  description = "Project Name use for resource naming"
  type        = string
}

variable "environment" {
  description = "Environment name use for resource naming"
  type        = string
}
# variable "subnet_a_cidr" {
#   description = "CIDR range of Subnet A"
#   type        = string
# }

# variable "subnet_b_cidr" {
#   description = "CIDR range of Subnet B"
#   type        = string
# }

# variable "subnet_a_az" {
#   description = "Availability Zone for Subnet A"
#   type        = string
# }

# variable "subnet_b_az" {
#   description = "Availability Zone for Subnet B"
#   type        = string
# }

variable "subnets" {
  description = "Subnet configurations"

  type = map(object({
    netnum            = number
    availability_zone = string
    public            = optional(bool, false)
  }))
}