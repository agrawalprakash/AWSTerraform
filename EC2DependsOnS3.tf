# testing depends_on parameter
resource "aws_instance" "server" {
  ami = "ami-78989"
  instance_type = "t2.micro"
  depends_on = [
    aws_s3_bucket.mybucket
  ]
}

resource "aws_s3_bucket" "mybucket" {
  bucket = "mybucket99999"
}
