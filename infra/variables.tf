variable "bucket_name" {
  description = "Nombre único global para el bucket de S3"
  type        = string
}

variable "aws_region" {
  description = "Región de AWS"
  default     = "us-east-1"
}