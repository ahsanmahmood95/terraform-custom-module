#  Key pair can check code from aws provider documentation
resource aws_key_pair my_key {
        key_name = "${var.env}-infra-app_key"
        public_key = file("terra-ec2-key.pub")
        tags = {
          Environment = var.env
        }
}
#vps & security group can check code from aws provider documentation
resource aws_default_vpc default {
  
}

resource aws_security_group my_security_group {
    name = "${var.env}-infra-app-sg"
    description = "add security group"
    vpc_id = aws_default_vpc.default.id 

    #inbound rules can check code from aws provider documentation

    ingress {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "ssh open"
    }
    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "http open"
    }
   

    #outboud rules can check code from aws provider documentation
    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
        description = "all open access"
    }
    
    tags = {
        Name = "${var.env}-infra-app_key"
    }
  
}

#ec2 instance can check code from aws provider documentation

resource "aws_instance" "my_instance" {
    count = var.instance_count
    key_name = aws_key_pair.my_key.key_name
    security_groups = [aws_security_group.my_security_group.name]
    instance_type = var.instance_type
    ami = var.ec2_ami_id #ubuntu

    root_block_device {
      volume_size = var.env =="prd" ? 20 : 10
      volume_type = "gp3"
    }
    tags = {
        Name = "${var.env}-infra-app-instance"
    }
  
}