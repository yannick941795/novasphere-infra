data "aws_ssm_parameter" "ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}
module "web" {
  #checkov:skip=CKV_TF_1:Course requires a named Git tag.
  source         = "git::https://github.com/yannick941795/novasphere-web.git?ref=v1.0.2"
  ami_id         = data.aws_ssm_parameter.ami.value
  environment    = var.environment
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
  instance_type  = "t3.micro"
  parameter      = aws_ssm_parameter.db_password.name
}
output "alb_dns_name" { value = module.web.alb_dns_name }
output "demo_url" {
  value = "http://${module.web.alb_dns_name}/"
}


#output "demo_target_group_arn" {
#  value = module.web.target_group_arn
#}
