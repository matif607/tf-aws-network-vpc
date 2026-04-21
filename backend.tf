terraform {
    backend "s3" {
        encrypt = true
        region = "us-east-1"
        bucket = "terraformlearningbucket123"
        key = "learn/terraform.tfstate"
        use_lockfile = true
        dynamodb_table = "terraform"
    }
}