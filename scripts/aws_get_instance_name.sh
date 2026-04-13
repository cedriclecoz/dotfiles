#!/usr/bin/env bash
instance_id=${1}
if [ "$1" != "" ]; then
    profile="default"
    if [ "$2" != "" ]; then
       cat ~/.aws/credentials | grep "\[$2\]" 2>&1 > /dev/null
       if [ $? -ne 0 ]; then
           echo "profile $2 not in ~/.aws/credentials.... abort.." 
           return -1
       fi  
       profile="$2"
    fi
    instance_name=$(aws --profile ${profile} ec2 describe-instances --instance-ids ${instance_id} --query "Reservations[].Instances[].Tags[?Key=='Name'].Value" --output text)
    echo ${instance_name}
fi