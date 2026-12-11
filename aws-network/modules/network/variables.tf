variable "vpc_cidr" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "subnets" {
  description = "Subnet configurations"

  type = map(object({
    netnum            = number
    availability_zone = string
    public            = optional(bool, false)
  }))

  validation {
    condition = alltrue([
      for subnet in values(var.subnets) :
      subnet.netnum >= 0 &&
      subnet.netnum <= 255 &&
      floor(subnet.netnum) == subnet.netnum
    ])

    error_message = "Subnet numbers must be integers between 0 and 255."
  }

  validation {
    condition = length(distinct([
      for subnet in values(var.subnets) :
      subnet.netnum
    ])) == length(var.subnets)

    error_message = "Subnet numbers must be unique."
  }
}