data "aws_vpc" "robodev" {
  filter {
    name = "tag:Name"
    # values = ["roboshop-dev"]
    values = ["default-dev"] #used this to create jenkins master and agent in def vpc with tf
  }
}

data "aws_subnet" "sub_dev" {
  filter {
    name   = "tag:Name"
    # values = ["roboshop-dev-sub-01"]  # Replace with the subnet's tag value
    values = ["default-dev-sub-01"] #used this to create jenkins master and agent in def vpc with tf
  }
}

data "aws_ami" "golden_main" {

    most_recent = true
    owners = ["600442391603"]

    filter {
        name   = "name"
        values = ["jenkins-golden-ami"]
    }

    filter {
        name   = "root-device-type"
        values = ["ebs"]
    }

    filter {
        name   = "virtualization-type"
        values = ["hvm"]
    }
}

#jenkins-agent
data "aws_ami" "agent_main" {

    most_recent = true
    owners = ["600442391603"]

    filter {
        name   = "name"
        values = ["jenkins-agent-ami"]
    }

    filter {
        name   = "root-device-type"
        values = ["ebs"]
    }

    filter {
        name   = "virtualization-type"
        values = ["hvm"]
    }
}

