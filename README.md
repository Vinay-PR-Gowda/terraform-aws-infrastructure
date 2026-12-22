# Modular AWS Infrastructure with Terraform

Provision AWS infrastructure using Terraform with a reusable,
module-based project structure.

> **Note:** This README describes the project structure visible in the
> repository. Review the variable names, resource configuration, and
> outputs in the `.tf` files and update the placeholders below before
> publishing the repository.

## Project structure

``` text
terraform-task/
├── main.tf
├── variables.tf
├── outputs.tf
├── modules/
│   ├── alb/
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   ├── asg/
│   │   ├── main.tf
│   │   └── variables.tf
│   ├── security/
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   └── variables.tf
│   └── vpc/
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
├── .gitignore
└── README.md
```

## Modules

  Module       Responsibility
  ------------ ---------------------------------------------------
  `vpc`        Defines the networking resources for the VPC.
  `security`   Defines security-related AWS resources and rules.
  `alb`        Defines the Application Load Balancer resources.
  `asg`        Defines the Auto Scaling Group resources.

The root configuration (`main.tf`) connects the modules. Root-level
`variables.tf` and `outputs.tf` define project inputs and expose
selected results.

## Architecture overview

The project is organized to separate networking, security, load
balancing, and compute scaling into independent Terraform modules. This
makes the configuration easier to understand, maintain, and reuse.

**Confirm the actual resources and traffic flow from the Terraform code
before adding a detailed architecture diagram.** The module names alone
do not establish which subnets, listeners, target groups, launch
templates, or security rules are configured.

## Prerequisites

Install and configure the following before deploying:

-   An AWS account.
-   AWS CLI.
-   Terraform CLI.
-   Git.
-   AWS credentials configured locally with an appropriate IAM identity.

Check the installed tools:

``` bash
aws --version
terraform version
git --version
```

Configure AWS credentials locally if you have not already done so:

``` bash
aws configure
```

Use an IAM identity with only the permissions required by the resources
in this project. Do not put access keys or secret keys in Terraform
files or commit them to Git.

## Getting started

### 1. Clone the repository

Replace the URL with your GitHub repository URL:

``` bash
git clone https://github.com/YOUR_GITHUB_USERNAME/terraform-aws-infrastructure.git
cd terraform-aws-infrastructure
```

### 2. Initialize Terraform

``` bash
terraform init
```

This downloads the required providers and initializes the working
directory.

### 3. Validate the configuration

``` bash
terraform fmt -recursive
terraform validate
```

Review any formatting changes before committing them.

### 4. Review the execution plan

``` bash
terraform plan
```

If the root module requires input variables, provide them using a local,
untracked `.tfvars` file:

``` bash
terraform plan -var-file="terraform.tfvars"
```

Create `terraform.tfvars` only after checking the variable declarations
in `variables.tf`. Do not commit this file if it contains
environment-specific or sensitive values.

### 5. Apply the configuration

After reviewing the plan and confirming the resources and estimated
costs:

``` bash
terraform apply
```

Terraform asks for confirmation before creating or changing
infrastructure. Read the plan carefully before approving it.

### 6. View outputs

``` bash
terraform output
```

This displays the outputs declared by the root module.

## Destroy the infrastructure

When the resources are no longer needed, review and destroy them to
avoid ongoing AWS charges:

``` bash
terraform plan -destroy
terraform destroy
```

Only run `terraform destroy` when you are certain that the resources
managed by this Terraform state can be deleted.

## Important security and state-management notes

-   Never commit AWS access keys, secret keys, passwords, private keys,
    or other credentials.
-   Do not commit `terraform.tfstate`, state backups, `.terraform/`, or
    sensitive `.tfvars` files.
-   Terraform state can contain sensitive infrastructure data. Store
    shared state in a properly secured remote backend when working in a
    team.
-   Protect the state and restrict access to it.
-   Review security group rules and public exposure before applying.
-   Check AWS pricing and remove test resources when finished.

## Useful Terraform commands

  -----------------------------------------------------------------------
  Command                             Purpose
  ----------------------------------- -----------------------------------
  `terraform init`                    Initialize the working directory.

  `terraform fmt -recursive`          Format Terraform files, including
                                      module files.

  `terraform validate`                Check configuration syntax and
                                      internal consistency.

  `terraform plan`                    Preview proposed infrastructure
                                      changes.

  `terraform apply`                   Apply the approved infrastructure
                                      changes.

  `terraform output`                  Display root-module outputs.

  `terraform destroy`                 Destroy resources managed by the
                                      current state.
  -----------------------------------------------------------------------

## Author

**Vinay Gowda**

-   GitHub: [Vinay-PR-Gowda](https://github.com/Vinay-PR-Gowda)

------------------------------------------------------------------------

If you find an issue or want to improve this project, feel free to open
an issue or submit a pull request.
