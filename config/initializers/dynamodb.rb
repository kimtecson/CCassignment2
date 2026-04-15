require "aws-sdk-dynamodb"

Aws.config.update(
  region: "us-east-1",
  endpoint: "http://localhost:8000",
  credentials: Aws::Credentials.new("fake", "fake")
)
