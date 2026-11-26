#Local Backend
terraform {
  backend "local" {
    path = "./network.tfstate"
  }
}

