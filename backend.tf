# backendの定義
terraform {
  backend "s3" {
    bucket = "★★作成したバケットの名前★★"
    key = "chapter-5/terraform.tfstate"
    region = "ap-northeast-1"
  }
}