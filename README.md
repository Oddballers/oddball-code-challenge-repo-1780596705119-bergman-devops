# oddball-code-challenge-repo-1780596705119-bergman-devops

# Devops Coding Challenge for Josh

## Problem Description
Josh, this coding challenge is designed for a **Devops** position and is scoped for an **intermediate level** candidate. The exercise focuses on AWS-first infrastructure as code using Terraform, reflecting the role emphasis on cloud provisioning, repeatability, and operational clarity. You will work from the provided starter files to complete a small but realistic infrastructure module that provisions a basic web application stack in AWS.

The challenge is designed to be completed in **90 minutes**. The goal is not to build a production-grade platform, but to demonstrate practical Devops skills in Terraform structure, AWS resource modeling, variable usage, outputs, and maintainable infrastructure design.

You are given a clean starter project that initializes Terraform configuration for AWS. Your task is to extend it so that it provisions:
- A VPC with public subnets
- Security groups for a web service
- An EC2 instance running a simple HTTP service via user data
- Useful Terraform outputs

This challenge is tailored toward the role requirements with strong emphasis on **AWS** and **Terraform**, while also reflecting hands-on infrastructure organization and operational thinking expected from someone with practical engineering experience.

## Requirements
Complete the starter project so that it satisfies the following:

1. **AWS Provider and Terraform Setup**
   - Use the existing Terraform project structure.
   - Keep the configuration compatible with Terraform `>= 1.5.0`.
   - Use the AWS provider already declared in the starter files.

2. **Networking**
   - Create a VPC using the provided CIDR variable.
   - Create **2 public subnets** across different availability zones.
   - Create and attach an Internet Gateway.
   - Create a route table and associate it with both public subnets.
   - Add a default route to the Internet Gateway.

3. **Security**
   - Create a security group for the web instance.
   - Allow inbound HTTP (`80`) from `0.0.0.0/0`.
   - Allow inbound SSH (`22`) from the CIDR specified by `ssh_ingress_cidr`.
   - Allow all outbound traffic.

4. **Compute**
   - Provision **one EC2 instance** in one of the public subnets.
   - Use the provided AMI and instance type variables.
   - Attach the web security group.
   - Use user data to install and run a simple web server that returns a basic page indicating the environment name.

5. **Outputs**
   - Output the following:
     - VPC ID
     - Public subnet IDs
     - Security group ID
     - EC2 public IP
     - EC2 public DNS

6. **Code Quality**
   - Keep the code readable and modular within the provided files.
   - Use tags consistently.
   - Do not introduce unnecessary complexity.

## Technical Specifications
- Language/Tooling: **Terraform**, **AWS**
- Expected completion time: **90 minutes**
- Starter files are provided in:
  - `main.tf`
  - `variables.tf`
  - `outputs.tf`
  - `user_data.sh.tpl`
  - `terraform.tfvars.example`
- Region should be configurable via variable.
- Use only resources necessary to satisfy the requirements.
- You may use Terraform functions such as `templatefile`, `merge`, `cidrsubnet`, and `toset` if helpful.
- Keep the implementation in a single stack; no remote state or CI/CD setup is required.
- Assume credentials are supplied through standard AWS authentication methods outside this project.

## Evaluation Criteria
Your submission will be evaluated on:

1. **Correctness**
   - Terraform validates successfully.
   - Resources match the requested AWS architecture.
   - Outputs are accurate and useful.

2. **Terraform Fundamentals**
   - Appropriate use of variables, locals, and outputs.
   - Clean interpolation and tagging practices.
   - Reasonable resource naming.

3. **Devops Practicality**
   - Infrastructure is understandable and reproducible.
   - Networking and security choices are sensible for a simple public web service.
   - User data successfully starts a basic HTTP service.

4. **Maintainability**
   - Clear code organization.
   - Minimal duplication.
   - Comments only where helpful.

5. **Communication**
   - If you make assumptions, document them in your submission notes.
   - Briefly explain any tradeoffs or simplifications.

## Submission Instructions
1. Complete the Terraform code in the provided starter files.
2. Include a short note with:
   - Any assumptions you made
   - Anything you would improve with more time
   - The Terraform commands you used to validate your solution
3. Submit the completed project files.
4. Do **not** paste starter file contents into this README; work directly in the provided files by path.

Optional validation steps you may run locally:
- `terraform fmt -recursive`
- `terraform init`
- `terraform validate`
- `terraform plan -var-file=terraform.tfvars`
