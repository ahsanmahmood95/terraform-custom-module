module "dev-infra" {
    source = "./infra-app"
    env = "dev"
    bucket_name = "infra-app-bucket-stg-tst"
    instance_count = 1
    instance_type = "t3.micro"
    ec2_ami_id = "ami-0360c520857e3138f" #ubuntu
    hash_key = "studentID"
}
module "prd-infra" {
    source = "./infra-app"
    env = "prd"
    bucket_name = "infra-app-bucket-stg-tst"
    instance_count = 2
    instance_type = "t3.small"
    ec2_ami_id = "ami-0360c520857e3138f" #ubuntu
    hash_key = "studentID"
}
module "stg-infra" {
    source = "./infra-app"
    env = "stg"
    bucket_name = "infra-app-bucket-stg-tst"
    instance_count = 1
    instance_type = "c7i-flex.large"
    ec2_ami_id = "ami-0360c520857e3138f" #ubuntu
    hash_key = "studentID"

}