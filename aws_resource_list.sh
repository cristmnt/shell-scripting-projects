
#!/bin/bash

##################################################################
# Script: aws_resource_list.sh
# Description: List AWS resources based on service and region
# Author: Naseem Swabah V
# Version: v0.0.2
#
# Supported Services:
# EC2, S3, RDS, DynamoDB, Lambda, EBS, ELB,
# CloudFront, CloudWatch, SNS, SQS, Route53,
# VPC, CloudFormation, IAM
#
# Usage: ./aws_resource_list.sh <region> <service_name>
# Example: ./aws_resource_list.sh us-east-1 EC2
##################################################################

# Check arguments
if [ $# -ne 2 ]; then
    echo "Usage: $0 <region> <service_name>"
    exit 1
fi

# Assign arguments
aws_region=${1,,}
aws_service=${2,,}

# Check AWS CLI installation
if ! command -v aws &>/dev/null; then
    echo "AWS CLI is not installed. Please install it."
    exit 1
fi

# Check AWS credentials
if ! aws sts get-caller-identity --output json &>/dev/null; then
    echo "AWS credentials are not configured or are invalid."
    exit 1
fi

# Validate region for regional services
if [[ -z "$aws_region" ]]; then
    echo "Region cannot be empty."
    exit 1
fi

# Execute AWS CLI command
case "$aws_service" in

    ec2)
        echo "Listing EC2 Instances in $aws_region"
        aws ec2 describe-instances --region "$aws_region"
        ;;

    rds)
        echo "Listing RDS Instances in $aws_region"
        aws rds describe-db-instances --region "$aws_region"
        ;;

    s3)
        echo "Listing S3 Buckets"
        aws s3api list-buckets
        ;;

    cloudfront)
        echo "Listing CloudFront Distributions"
        aws cloudfront list-distributions
        ;;

    vpc)
        echo "Listing VPCs in $aws_region"
        aws ec2 describe-vpcs --region "$aws_region"
        ;;

    iam)
        echo "Listing IAM Users"
        aws iam list-users
        ;;

    route53)
        echo "Listing Route53 Hosted Zones"
        aws route53 list-hosted-zones
        ;;

    cloudwatch)
        echo "Listing CloudWatch Alarms in $aws_region"
        aws cloudwatch describe-alarms --region "$aws_region"
        ;;

    cloudformation)
        echo "Listing CloudFormation Stacks in $aws_region"
        aws cloudformation describe-stacks --region "$aws_region"
        ;;

    lambda)
        echo "Listing Lambda Functions in $aws_region"
        aws lambda list-functions --region "$aws_region"
        ;;

    sns)
        echo "Listing SNS Topics in $aws_region"
        aws sns list-topics --region "$aws_region"
        ;;

    sqs)
        echo "Listing SQS Queues in $aws_region"
        aws sqs list-queues --region "$aws_region"
        ;;

    dynamodb)
        echo "Listing DynamoDB Tables in $aws_region"
        aws dynamodb list-tables --region "$aws_region"
        ;;

    ebs)
        echo "Listing EBS Volumes in $aws_region"
        aws ec2 describe-volumes --region "$aws_region"
        ;;

    elb)
        echo "Listing Load Balancers in $aws_region"
        aws elbv2 describe-load-balancers --region "$aws_region"
        ;;

    *)
        echo "Invalid service: $aws_service"
        echo "Supported services:"
        echo "EC2 S3 RDS DynamoDB Lambda EBS ELB"
        echo "CloudFront CloudWatch SNS SQS Route53"
        echo "VPC CloudFormation IAM"
        exit 1
        ;;

esac

# Check command execution status
if [ $? -eq 0 ]; then
    echo "Resource listing completed successfully."
else
    echo "Failed to list AWS resources."
    exit 1
fi
