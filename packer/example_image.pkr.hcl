packer {
  required_plugins {
    amazon = {
      source  = "github.com/hashicorp/amazon"
      version = "1.2.6"
    }
    ansible = {
      source  = "github.com/hashicorp/ansible"
      version = "1.1.0"
    }
  }
}

variable "region" {
  type    = string
  default = "${env("AWS_REGION")}"
}

locals { timestamp = regex_replace(timestamp(), "[- TZ:]", "") }

data "amazon-ami" "source_ami" {
  region      = var.region
  owners      = [137112412989]
  most_recent = true
  
  filters = {
    architecture        = "x86_64"
    name                = "*al2023-ami-2023.**"
    root-device-type    = "ebs"
    virtualization-type = "hvm"
  }
}

source "amazon-ebs" "example_ami" {
  region                      = var.region
  ami_name                    = "example-ami-${local.timestamp}"
  instance_type               = "t3.small"
  source_ami                  = data.amazon-ami.source_ami.id
  # Add id of subnet where packer images are built
  subnet_id                   = "subnet-0b852cc780d1673c2"
  ssh_username                = "ec2-user"
  imds_support                = "v2.0"
  associate_public_ip_address = true
  encrypt_boot                = true
  # Add ARN of KMS key used to encrypt disk image
  kms_key_id                  = "arn:aws:kms:eu-west-2:431386973431:key/139d1ba1-7651-43c9-9fcd-129b6285b27e"

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    Name    = "example_ami"
  }
}

build {
  sources = ["source.amazon-ebs.example_ami"]

  provisioner "ansible" {
    playbook_file   = "../ansible/example-ami.yml"
    use_proxy       = false
  }
}
