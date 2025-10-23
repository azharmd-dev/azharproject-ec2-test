module "catalogue" {
  source = "../aws-inst-terraform"
  ami_id = "ami-09c813fb71547fc4f"
  sg_ids = ["sg-06e98ee3d4e95cf41"]
  instance_type = "t3.micro"
  tags = {
    Name = "module-demo"
  }
  }

output "pub_ip" {
    value = module.catalogue.public_ip    
  }

output "pri_ip" {
    value = module.catalogue.private_ip    
  }

output "inst_id" {
    value = module.catalogue.instance_id
}