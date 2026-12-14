#!/usr/bin/env bash
instance_id=${1}
if [ "$1" != "" ]; then
    profile="default"
    if [ "$2" != "" ]; then
       if ! aws configure list-profiles 2>/dev/null | grep -qxF "$2"; then
           echo "profile $2 not found in ~/.aws/config or ~/.aws/credentials.... abort.." >&2
           exit 1
       fi
       profile="$2"
    fi
    instance_name=$(aws --profile ${profile} ec2 describe-instances --instance-ids ${instance_id} --query "Reservations[].Instances[].Tags[?Key=='Name'].Value" --output text)
    echo ${instance_name}
fi
