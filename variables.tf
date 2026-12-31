variable "environment" {
  description = "Environment name. Also the name of its GitHub environment"
  type        = string
  default     = "prod"
}

variable "name_suffix" {
  description = "Suffix for resource names, the same as in the bootstrap repository"
  type        = string
  default     = "prd1"
}
