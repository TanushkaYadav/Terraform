provider "aws" {
  profile = "tanu"
  region  = "ap-south-1"
}

module "vpc" {
  source = "../../module/vpc"
  application = "iata"
  env         = "dev"

  vpc_cidr = "10.0.0.0/16"

  private_subnet = [
    "10.0.16.0/20", 
    "10.0.48.0/20",
    "10.0.128.0/20",
    "10.0.96.0/20"
  ]

  public_subnet = ["10.0.32.0/20"]


  
  availabilityzone = [
    "ap-south-1a",
    "ap-south-1b",
    "ap-south-1c"
  ]

  tags = {
    application     = "iata"
    environment     = "dev"
    owner           = "tanushka"
    owner-id        = "tanushkay1304@gmail.com"
    bussiness-unit  = "112233"
  }
}