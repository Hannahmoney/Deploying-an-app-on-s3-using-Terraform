provider "aws" {
  region = "us-east-1"
}

module "s3" {
  source = "../module/s3"
  bucket_name = "meme-app-bucket-12345x"
}