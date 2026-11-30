terraform {
  backend "s3" {
    bucket       = "novasphere-tfstate-533267415384-gyt"
    key          = "projet/prod/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
