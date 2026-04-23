provider "aws" {
  region = var.aws_region
}

# Creación del Bucket
resource "aws_s3_bucket" "static_site" {
  bucket = var.bucket_name
}

# Configuración de Hosting Estático
resource "aws_s3_bucket_website_configuration" "hosting" {
  bucket = aws_s3_bucket.static_site.id
  index_document { suffix = "index.html" }
}

# Desactivar Bloqueo de Acceso Público
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.static_site.id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# Política de Lectura Pública
resource "aws_s3_bucket_policy" "read_access" {
  depends_on = [aws_s3_bucket_public_access_block.public_access]
  bucket     = aws_s3_bucket.static_site.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicReadGetObject"
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:GetObject"
      Resource  = "${aws_s3_bucket.static_site.arn}/*"
    }]
  })
}