#!/usr/bin/env bash
instance_name=${1}
if [ "$1" != "" ]; then
    profile="default"
    if [ "$2" != "" ]; then
       if ! aws configure list-profiles 2>/dev/null | grep -qxF "$2"; then
           echo "profile $2 not found in ~/.aws/config or ~/.aws/credentials.... abort.." >&2
           exit 1
       fi
       profile="$2"
    fi
    instance_id=$(aws --profile ${profile} ec2 describe-instances --filter "Name=tag:Name,Values=${instance_name}" --query "Reservations[].Instances[?State.Name == 'running'].InstanceId[]" --output text)
    echo ${instance_id}
fi
