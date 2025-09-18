resource "aws_iam_user" "developer" {
  name = "developer-readonly"
}

resource "aws_iam_group" "developer_group" {
  name = "developer-readonly-group"
}

resource "aws_iam_group_policy_attachment" "developer_readonly_policy" {
  group      = aws_iam_group.developer_group.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSReadOnlyAccess"
}

resource "aws_iam_group_membership" "developer_membership" {
  name  = "developer-group-membership"
  users = [aws_iam_user.developer.name]
  group = aws_iam_group.developer_group.name
}

resource "aws_iam_access_key" "developer_keys" {
  user = aws_iam_user.developer.name
}

output "developer_access_key_id" {
  value     = aws_iam_access_key.developer_keys.id
  sensitive = false
}

output "developer_secret_access_key" {
  value     = aws_iam_access_key.developer_keys.secret
  sensitive = true
}
