variable "db_sg_id" {}
variable "pri_sub_5a_id" {}
variable "pri_sub_6b_id" {}

variable "db_username" {
  description = "The username for the RDS database"
  type        = string
}

variable "db_password" {
  description = "The password for the RDS database"
  type        = string
  sensitive   = true
}

variable "db_sub_name" {
    default = "capstone-project-db-subnet-a-b"
}
variable "db_name" {
   default = "capstonedb"
}
