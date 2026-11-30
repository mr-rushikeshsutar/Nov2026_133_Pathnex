
output "instance_id" {
  value = aws_instance.pathnex_ec2.id
}

output "public_ip" {
  value = aws_instance.pathnex_ec2.public_ip
}

output "public_dns" {
  value = aws_instance.pathnex_ec2.public_dns
}

output "ebs_volume_id" {
  value = aws_ebs_volume.pathnex_ebs.id
}

output "security_group_id" {
  value = aws_security_group.pathnex_sg.id
}
