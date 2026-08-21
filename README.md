thomasdivelbiss.com

Personal portfolio site, built and deployed as IaC to demonstrate hands-on AWS and Terraform work
__Live:__ https://thomasdivelbiss.com

# Architecture

- **Route 53** - domain registration and DNS, automated DNS validation for ACM TLS certificate
- **ACM** - TLS certificate
- **AWS CloudFront** - CDN and TLS termination using OAC instead of a public bucket
- **S3** - site content storage. Public access blocked and only reachable through CloudFront
- **AWS Budgets** - account wide spend alerting
- **Terraform** - state stored remotely in S3 with native S3 locking

# Key Design Decisions
- **Private Bucket + OAC** - This is practice for securing the bucket, only allowing access through CloudFront with an IAM policy scoped specifically for that bucket. Demonstrating use of specific IAM policy for security
- **Least Privilege IAM** - Instead of pre-granting permissions to whole services, permissions were only added to policy once it was required, including scoping to specific ARN where applicable
- **AWS Budget Alerts** - Since it's a practice project meant for hiring managers, I want to make sure any mistakes I might make don't lead to runaway cost

# Repo Structure
infrastructure/ Terraform configuration
site/ Site content

Intentionally split here so that CI can trigger content deploys and infrastructure changes independently

# Status
- **Complete** - Static live site at a custom domain served over https via CloudFront
- **Complete** - Fully reproducible through Terraform
- **In Progress** - CI/CD for content deploys via GitHub Actions using OIDC
- **Planned** - Additional FastAPI/PostgreSQL backend project accessible through site
- **Planned** - JavaScript and DynamoDB elements for additional site features

# License
The infrastructure code in **infrastructure/** is MIT licensed - see **infrastructure/LICENSE**. Personal content under **site/** is not covered by that license.
