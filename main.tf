terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "5.54.1"
    }
  }
}
provider "aws" {
    region = "eu-north-1"
}

locals {
  user_data = yamldecode(file("./users.yaml")).users   #yamldecode --->> to change in json

  #For multiple policy in single user
  user_role_pair = flatten([for user in local.user_data : [for role in user.roles : {
    username = user.username
    role = role
  }]])
}

resource "aws_iam_user" "main" {
  for_each = toset(local.user_data[*].username)
  name = each.value
}

output "output" {
  value = local.user_data
}

#Create password for users

resource "aws_iam_user_login_profile" "profile" {
  for_each = aws_iam_user.main
  user = each.value.name
  password_length = 12

  lifecycle {
    ignore_changes = [ 
      password_length ,
      password_reset_required,
      pgp_key ,
     ]
  }
}

output "password" {
  value = aws_iam_user_login_profile.profile
}

#Attach policy

resource "aws_iam_user_policy_attachment" "policy" {

for_each = {
  for pair in local.user_role_pair :
  "${pair.username}-${pair.role}" => pair
}

  user       = aws_iam_user.main[each.value.username].name
  policy_arn = "arn:aws:iam::aws:policy/${each.value.role}"
  
}