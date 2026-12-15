# test fiche 5
# on recupere vpc et subnets depuis le state de network
data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = var.state_bucket
    key    = "network/terraform.tfstate"
    region = var.region
  }
}

module "application" {
  source = "../../../modules/application"

  project       = var.project
  env           = var.env
  instance_type = var.instance_type
  vpc_id        = data.terraform_remote_state.network.outputs.vpc_id
  # premier subnet public = us-east-1a
  subnet_id = data.terraform_remote_state.network.outputs.public_subnets[0]
}
