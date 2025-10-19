provider "aws" {
  region = "us-east-1"
}

data "aws_vpc" "data-source-demo" {
  id = "vpc-0725153fb7bdc6419"
}

resource "aws_internet_gateway" "data_source_igw_terraform" {
  vpc_id = data.aws_vpc.data-source-demo.id

  tags = {
    Name = "data-source-igw-terraform"
  }
}

