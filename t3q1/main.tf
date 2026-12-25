resource "aws_sns_topic" "nautilus_sns_topic" {
  name = local.KKE_SNS_TOPIC_NAME
}

resource "aws_iam_role" "nautilus_sns_role" {
  name = local.KKE_ROLE_NAME

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "nautilus_sns_policy" {
  name = local.KKE_POLICY_NAME

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = "sns:Publish"
        Effect   = "Allow"
        Resource = aws_sns_topic.nautilus_sns_topic.arn
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "nautilus_sns_policy_attachment" {
  role       = aws_iam_role.nautilus_sns_role.name
  policy_arn = aws_iam_policy.nautilus_sns_policy.arn
}