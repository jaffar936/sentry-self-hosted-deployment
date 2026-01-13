output "sentry_public_ip" {
  description = "Public IP of the Sentry EC2 instance"
  value       = module.sentry_ec2.public_ip
}
