module "stackgen_3bbfca4b-68cd-4ce6-98b0-5b80c1f17175" {
  source                  = "./modules/aws_lambda_function"
  architectures           = ["x86_64"]
  code_signing_config_arn = null
  dead_letter_config      = []
  description             = null
  environment             = []
  ephemeral_storage = [{
    size = 512
  }]
  file_system_config                 = []
  filename                           = null
  function_name                      = null
  handler                            = null
  image_config                       = []
  image_uri                          = null
  kms_key_arn                        = null
  layers                             = null
  logging_config                     = []
  memory_size                        = "128"
  package_type                       = "Zip"
  publish                            = false
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = null
  reserved_concurrent_executions     = -1
  role                               = null
  runtime                            = null
  s3_bucket                          = null
  s3_key                             = null
  skip_destroy                       = null
  snap_start                         = []
  source_code_hash                   = null
  tags                               = null
  timeout                            = 3
  timeouts                           = null
  tracing_config                     = []
  vpc_config                         = []
}

module "stackgen_8a801183-e75e-4740-af1f-01b2927eb353" {
  source              = "./modules/aws_s3_bucket"
  bucket              = "sg-sample-bucket"
  force_destroy       = true
  object_lock_enabled = false
  tags                = {}
}

module "stackgen_a2596a32-cf41-4ae9-8ade-5f45eb424997" {
  source                  = "./modules/aws_lambda_function"
  architectures           = ["x86_64"]
  code_signing_config_arn = null
  dead_letter_config      = []
  description             = null
  environment             = []
  ephemeral_storage = [{
    size = 512
  }]
  file_system_config                 = []
  filename                           = null
  function_name                      = "s3-processor"
  handler                            = "index.handler"
  image_config                       = []
  image_uri                          = null
  kms_key_arn                        = null
  layers                             = []
  logging_config                     = []
  memory_size                        = 128
  package_type                       = "Zip"
  publish                            = false
  replace_security_groups_on_destroy = null
  replacement_security_group_ids     = []
  reserved_concurrent_executions     = -1
  role                               = "a"
  runtime                            = "nodejs18.x"
  s3_bucket                          = null
  s3_key                             = null
  skip_destroy                       = null
  snap_start                         = []
  source_code_hash                   = null
  tags                               = {}
  timeout                            = 30
  timeouts                           = null
  tracing_config                     = []
  vpc_config                         = []
}

