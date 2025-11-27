provider "aws" {
	region = "ap-south-1"
}

provider "aws" {
	alias = "east"
	region = "us-east-1"
}

resource "aws_instance" "east_instance" {
	provider = aws.east
	ami = "ami-0ecb62995f68bb549"
	instance_type = "t3.micro"
}

resource "aws_instance" "ap_south_instance" {
	ami = "ami-02b8269d5e85954ef"
	instance_type = "t3.micro"
}

#output
output "ap_south_public_ip" {
	value = aws_instance.ap_south_instance.public_ip
}
output "us_east_public_ip" {
	value = aws_instance.east_instance.public_ip
}