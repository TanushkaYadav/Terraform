provider "aws" {
  profile = "tanu"
  region  = "ap-south-1"
}

module "vpc" {
  source = "../../module/vpc"

  # ✅ REQUIRED (missing error ka fix)
  application = "iata"
  env         = "dev"

  vpc_cidr = "10.0.0.0/16"

  # ❌ OLD: private_subnet_cidr → ✅ NEW: private_subnet
  private_subnet = [
    "10.0.1.0/24",
    "10.0.2.0/24",
    "10.0.5.0/24",
    "10.0.6.0/24",
    "10.0.7.0/24"
  ]

  # ❌ OLD: public_subnet_cidr → ✅ NEW: public_subnet
  public_subnet = [
    "10.0.3.0/24",
    "10.0.4.0/24"
  ]

  # ❌ OLD: availability_zone → ✅ NEW: availabilityzone
  availabilityzone = [
    "ap-south-1a",
    "ap-south-1b",
    "ap-south-1c"
  ]

  tags = {
    application     = "iata"
    environment     = "dev"
    owner           = "john.doe"
    owner-id        = "atulyw@greamio.com"
    bussiness-unit  = "112233"
  }
}