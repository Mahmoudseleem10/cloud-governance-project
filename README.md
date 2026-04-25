# Cloud Governance & Cost Optimization

## Problem
Dev teams often leave EC2 instances running outside business hours,
leading to unnecessary cloud costs.

## Solution
Automated governance framework using Terraform that:
- Stops EC2 instances outside business hours using EventBridge schedules
- Monitors environment compliance using Lambda functions
- Centralizes logs and metrics using CloudWatch
- Sends real-time alerts to the team using SNS

## Architecture
![Architecture Diagram](diagram.png)

## Services Used
- **Terraform** — Infrastructure as Code
- **Amazon EventBridge** — Scheduled rules for start/stop
- **AWS Lambda** — Compliance checks
- **Amazon CloudWatch** — Centralized logging
- **Amazon SNS** — Real-time notifications

## How to Use
1. Clone the repo
2. Configure AWS credentials
```bash
aws configure
```
3. Update `terraform.tfvars` with your values
4. Run Terraform
```bash
terraform init
terraform plan
terraform apply
```

> **Note:** A `lambda.zip` file is required containing the Lambda function code before running `terraform apply`.

## Variables
| Variable | Description | Default |
|----------|-------------|---------|
| region | AWS region | us-east-1 |
| project_name | Project name | cloud-governance |
| environment | Environment name | dev |
| business_hours_start | Start hour | 8 |
| business_hours_end | End hour | 18 |
| alert_email | Email for alerts | - |