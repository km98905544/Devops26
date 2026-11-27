terraform {
  backend "s3" {
    bucket         = "my-tf-devops27-kiran-58443546571"
    key            = "Buckets/terraform.tfstate"
    region         = "us-east-1"
    use_lockfile   = true
  }
}
