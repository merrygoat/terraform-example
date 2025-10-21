data "terraform_remote_state" "foundation_infra" {
  backend = "s3"
  config = {
    bucket = "${var.envname}-terraform-remote-state"
    key    = "foundation-infra/${var.envname}.tfstate"
    region = var.region
  }
}