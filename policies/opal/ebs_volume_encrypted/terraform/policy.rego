package policies.ebs_volume_encrypted

import data.lacework.iac

resource_type = "MULTIPLE"

ebs_volumes = iac.resources("aws_ebs_volume")

policy[p] {
    resource = ebs_volumes[_]
    is_encrypted(resource)
    p = iac.allow_resource(resource)
}

policy[p] {
    resource = ebs_volumes[_]
    not is_encrypted(resource)
    p = iac.deny_resource_with_message(resource, "EBS volume must be encrypted")
}

is_encrypted(resource) {
    resource.encrypted == true
}
