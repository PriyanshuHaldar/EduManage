
output "instance_id" {
  value = aws_instance.edumanage.id
}

output "public_ip" {
  value = aws_instance.edumanage.public_ip
}

output "public_dns" {
  value = aws_instance.edumanage.public_dns
}

output "ssh_command" {
  value = "ssh -i <your-private-key.pem> ubuntu@${aws_instance.edumanage.public_ip}"
}
