package policies.tf_sample_custom_policy

import rego.v1

input_type := "tf"

resource_type := "aws_s3_bucket"

default allow = false

# Add Rego.v1 Policy # 


allow if {
    input.logging[_].target_bucket = "example"
}
