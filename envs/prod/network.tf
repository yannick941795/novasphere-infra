module "vpc" {
  #checkov:skip=CKV_TF_1:Course requires a public registry module.
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 6.0"

  name = "novasphere-${var.environment}"
  cidr = "10.20.0.0/16"

  azs            = ["us-east-1a", "us-east-1b"]
  public_subnets = ["10.20.1.0/24", "10.20.2.0/24"]

  enable_nat_gateway      = false
  map_public_ip_on_launch = true
}
