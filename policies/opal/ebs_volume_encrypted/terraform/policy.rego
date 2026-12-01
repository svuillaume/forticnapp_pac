package policies.simple_policy_custom_message

import rego.v1

resource_type := "aws_ebs_volume"

deny contains msg if {
	not input.encrypted
	msg = "EBS volumes should be encrypted"
}

