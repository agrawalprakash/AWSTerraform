# Create rds database using terraform
resource "aws_db_instance" "myrds" {
    engine = "mysql"
    engine_version = "0.0.27"
    allocated_storage = 20
    instance_class = "db.t3.micro"
    storage_type = gp2
    identifier = "mydb"
    username = "admin"
    password = "pass"
    skip_final_snapshot =true
    tags = { 
        Name = "Myrdsdb"
    }
}