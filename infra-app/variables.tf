variable "env" {
  description = "This is enviornment for infra"
  type = string
}
variable "bucket_name" {
  description = "This is bucket name for infra"
  type = string  
}
variable "instance_count" {
  description = "This is no. of ec2 instance"
  type = number  
}
variable "instance_type" {
  description = "This is instance type"
  type = string  
}
variable "ec2_ami_id" {
  description = "This is ami id"
  type = string  
}
variable "hash_key" {
  description = "This is hash key for my dynamodb infra table"
  type = string  
}