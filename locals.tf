locals {
    vpc_id      = data.aws_vpc.robodev.id
    ami_id      = data.aws_ami.golden_main.id
    agent_ami_id = data.aws_ami.agent_main.id
    common_tags = {
        Project = var.project
        Environment = var.environment
        Terraform = "true"
    }
}