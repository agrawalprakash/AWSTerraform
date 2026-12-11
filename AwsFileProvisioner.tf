# copy engine config yaml file
provisioner "file" {
    source = "${path.module}/engine-config.yaml"
    destination = "/home/ubuntu/engine-config.yaml"
    connection {
        type = "ssh"
        user = "ubuntu"
    private_key = file("${path.module}/${var.keypair_name}"}
        host = self.public_ip
    }
}
