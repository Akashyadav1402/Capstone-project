variable "project_name"{}

variable "ami" {
    default = "ami-052064a798f08f0d3"
}

variable "cpu" {
    default = "t3.micro"
}

variable "key_name" {}

variable "client_sg_id" {}

variable "max_size" {
    default = 4
}

variable "min_size" {
    default = 2
}

variable "desired_cap" {
    default = 2
}

variable "asg_health_check_type" {
    default = "ELB"
}
variable "pub_sub_1a_id" {}
variable "pub_sub_2b_id" {}
variable "pri_sub_3a_id" {}
variable "pri_sub_4b_id" {}

variable "public_tg_arn" {}
variable "private_tg_arn" {}

