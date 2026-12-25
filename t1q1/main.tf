resource "aws_cloudformation_stack" "nautilus_dynamodb_stack" {
  name          = "nautilus-dynamodb-stack-t1q1"
  template_body = local.cf_template_body

  lifecycle {
    ignore_changes = [parameters]
  }
}