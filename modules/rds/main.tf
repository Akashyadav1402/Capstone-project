resource "aws_db_subnet_group" "db-subnet" {
  name       = var.db_sub_name
  subnet_ids = [var.pri_sub_5a_id, var.pri_sub_6b_id] # Private subnets in different AZs
}

resource "aws_db_instance" "db" {
  identifier              = "capstone-project-db-instance"
  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  username                = var.db_username
  password                = var.db_password
  db_name                 = var.db_name
  multi_az                = false
  storage_type            = "gp2"
  storage_encrypted       = false
  publicly_accessible     = false
  skip_final_snapshot     = true
  backup_retention_period = 1

  vpc_security_group_ids = [var.db_sg_id] # Security group

  db_subnet_group_name = aws_db_subnet_group.db-subnet.name

  tags = {
    Name = "capstone-project-db"
  }
}

# Read Replica Instance

resource "aws_db_instance" "db_read_replica" {
  identifier            = "capstone-project-db-instance-replica"
  replicate_source_db   = aws_db_instance.db.arn
  instance_class        = "db.t3.micro"
  publicly_accessible   = false
  storage_type          = "gp2"
  auto_minor_version_upgrade = true
  apply_immediately     = true
  skip_final_snapshot     = true

  vpc_security_group_ids = [var.db_sg_id]
  db_subnet_group_name   = aws_db_subnet_group.db-subnet.name

  tags = {
    Name = "capstone-project-db-replica"
  }
}
