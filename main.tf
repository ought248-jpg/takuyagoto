# provider
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }


backend "s3" {
    bucket = "実際のS3バケット名"
    key    = "chapter-6/prod/terraform.tfstate"
    region = "ap-northeast-1"
  }
}

provider "aws" {
  region = "ap-northeast-1"
}

# backend
terraform {
  backend "s3" {
    bucket = "★★backend機能で作成したS3バケット名★★"
    key    = "chapter-6/stage/terraform.tfstate"
    region = "ap-northeast-1"
  }
}

module "my_vpc" {
  source = "../modules"

  my_cidr_block = "10.0.0.0/16"
  my_env        = "prod"
}

# # moduleの利用
# module "my_vpc" {
#   # moduleの位置
#   source = "../modules"

#   # 変数へ値の設定
#   my_cidr_block = "172.16.0.0/16"
#   my_env        = "stage"
# }

# # ...
# #   backend "s3" {
# #     key    = "chapter-6/prod/terraform.tfstate"
# # ...
#   # 値の設定
#   my_cidr_block = "10.0.0.0/16"
#   my_env        = "prod"