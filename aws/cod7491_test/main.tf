# COD-7491 DEV5 test: deliberately insecure resources so the IaC scan reports new findings.
resource "aws_s3_bucket" "cod7491" {
  bucket = "cod7491-forticnapp-rename-test"
  acl    = "public-read-write"
}

resource "aws_security_group" "cod7491" {
  name = "cod7491-open-ssh"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_instance" "cod7491" {
  identifier          = "cod7491-test"
  engine              = "mysql"
  instance_class      = "db.t3.micro"
  allocated_storage   = 20
  username            = "admin"
  password            = "notarealpassword123"
  publicly_accessible = true
  storage_encrypted   = false
  skip_final_snapshot = true
}
