variable "region" { default = "eu-west-1" }
variable "environment" { default = "staging" }
variable "db_instance_class" { default = "db.t4g.medium" }
variable "db_password" {
  type      = string
  sensitive = true
}
