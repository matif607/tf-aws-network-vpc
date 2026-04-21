variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
    description = "CIDR Range of a VPC"

    validation {
      condition = can(cidrhost(var.vpc_cidr, 0))
      error_message = "VPC CIDR must be a valid CIDR block, eg: '10.0.0.0/16'"
    }
}

variable "vpc_name" {
  type = string
  default = "tf-vpc"
  description = "display name of the vpc"
}

variable "tags" {
    type = map(string)
    default = {}
    description = "additional tags for project and owner identification"
}

variable "project" {
  type = string
  description = "this tag defines to which team this VPC belongs"
  default = "default project"
}

variable "environment" {
  type = string
  description = "this variable defines the environment of the VPC"
  default = "dev"
}

variable "owner" {
  type = string
  description = "this tag defines the point of contact for which this VPC belongs"
  default = ""
}

variable "owner_email" {
  type = string
  description = "this tag defines the email of the point of contact for which this VPC belongs"
  default = ""
}

variable "tenancy" {
  type        = string
  default     = "default"
  description = "VPC tenancy. Should be 'default' unless dedicated VPC needed."

  validation {
    condition     = contains(["default", "dedicated"], var.tenancy)
    error_message = "Tenancy must be 'default' or 'dedicated'."
  }
}