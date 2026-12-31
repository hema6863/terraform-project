resource "aws_s3_bucket" "alc-s3" {
  bucket = "hema-prod-apps"

  tags = {
    # Name         = "sap-app"
    # Enviromnment = "prod"
    protect = "Yes"
  }
}