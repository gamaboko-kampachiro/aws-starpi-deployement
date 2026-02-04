output "ec2_public_ip" {
  value       = module.ec2.public_ip
  description = "Public IP of EC2 instance"
}
