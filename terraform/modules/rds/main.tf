
resource "aws_db_instance" "mysql" {
  identifier = "coretechfusions-${var.env}-db"
  engine = "mysql"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  username = var.db_user
  password = var.db_pass
  skip_final_snapshot = true
}
