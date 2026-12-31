# 1. Create S3 Bucket
resource "aws_s3_bucket" "mybucket" {
  bucket = "hema-terraform-policy-demo-20261230"
}

# 2. Create IAM Group
resource "aws_iam_group" "developers" {
  name = "developers"
}

# 3. Create S3 Policy
resource "aws_iam_policy" "s3_policy" {
  name        = "s3-access-policy"
  description = "Allow read access to S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Action = [
        "s3:ListBucket",
        "s3:GetObject",
        "s3:putObject"
      ]

      Resource = [
        aws_s3_bucket.mybucket.arn,
        "${aws_s3_bucket.mybucket.arn}/*"
      ]
    }]
  })
}

# 4. Attach Policy to Group
resource "aws_iam_group_policy_attachment" "attach" {
  group      = aws_iam_group.developers.name
  policy_arn = aws_iam_policy.s3_policy.arn
}

# 5. Create IAM User
resource "aws_iam_user" "developer" {
  name = "hema-developer"
}

# 6. Add User to Group
resource "aws_iam_user_group_membership" "developer_membership" {
  user = aws_iam_user.developer.name

  groups = [
    aws_iam_group.developers.name
  ]
}

