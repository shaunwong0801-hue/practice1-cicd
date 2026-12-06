resource "aws_security_group" "lambda_sg" {
  name        = "${var.project}-${var.env}-sg"
  description = "Lambda: no inbound, HTTPS out to S3 only"
  vpc_id      = var.vpc_id

  egress {
    description     = "HTTPS to S3 through the gateway endpoint"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    prefix_list_ids = [var.s3_prefix_list_id]


  }

  tags = {
    Name = "${var.project}-${var.env}-lambda-sg"
  }

}