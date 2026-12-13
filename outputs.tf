# bucket id

output "bucket_id" {
  value = aws_s3_bucket.michael.id
}
# bucket arn

output "bucket_arn" {
  value = aws_s3_bucket.michael.arn
}