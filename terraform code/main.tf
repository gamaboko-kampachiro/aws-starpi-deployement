module "ec2" {
  source        = "./modules/ec2"
  instance_name = "strapi-ec2"
  instance_type = "t3.micro"
  ami_id        = "ami-03f4878755434977f" # Amazon Linux 2 (ap-south-1)
}
