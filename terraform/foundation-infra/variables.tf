variable "envname" {
  type = string
}

variable "region" {
  type    = string
  default = "eu-west-2"
}

variable "availability_zones" {
  type = list(string)
  default = [
    "eu-west-2a"
  ]
}

variable "account_id" {
  type = string
}
