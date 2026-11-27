#Local Backend
terraform {
  backend "local" {
    path = "./myterraform.tfstate"
  }
}

