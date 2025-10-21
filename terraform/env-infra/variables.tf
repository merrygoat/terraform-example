variable "envname" {
  type = string
}

variable "envtype" {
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
  type = number
}

variable "web_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "web_instance_root_volume_size" {
  type    = number
  default = 8
}

variable "web_ebs_volume_size" {
  type    = number
  default = 6
}
