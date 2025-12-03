# Terraform + GCP — README

Short guide for using Terraform with Google Cloud credentials stored in a JSON service account file.

## Overview
Place a GCP service account JSON (example: `gcp-terraform-env-6a63398ebb87.json`) outside the repo and point Terraform/Google provider to it using the `GOOGLE_APPLICATION_CREDENTIALS` environment variable.

## Prerequisites
- Terraform installed (compatible version for your configs)
- GCP service account JSON downloaded to a safe location (example path relative to this README: `../gcp-terraform-env-6a63398ebb87.json`)
- Optional: gcloud SDK for additional tooling

## Recommended repo layout
- terraform/               <- your Terraform configs (current working dir)
- gcp-terraform-env-6a63398ebb87.json  <- stored outside repo (example: parent folder)
- .github/workflows/       <- GitHub Actions CI/CD workflows

## Terraform State Management
This project uses a **remote backend** with Google Cloud Storage (GCS) to store Terraform state:
```hcl
terraform {
  backend "gcs" {
    bucket = "gcp-terraform-env-tfstate"
    prefix = "terraform/state"
  }
}
```

### Setting up remote state (one-time setup)
1. Create the GCS bucket:
   ```
   gcloud config set project gcp-terraform-env
   gsutil mb gs://gcp-terraform-env-tfstate
   gsutil versioning set on gs://gcp-terraform-env-tfstate
   ```

2. Initialize Terraform:
   ```
   export GOOGLE_APPLICATION_CREDENTIALS="../gcp-terraform-env-6a63398ebb87.json"
   cd terraform
   terraform init
   ```

**Benefits:**
- State is persistent across local and CI/CD runs
- Automatic versioning for state recovery
- Team collaboration without manual state sharing
- Safe for production environments

## Secure the credentials
Add the JSON file to `.gitignore` and never commit it:
```
# .gitignore
*.json
gcp-*.json
.env
.env.local
```

The service account key file should:
- ✅ Be stored outside the repository
- ✅ Have restricted file permissions (chmod 400)
- ✅ Be added to `.gitignore`
- ✅ Never be committed to version control
- ✅ Be stored as a GitHub Secret for CI/CD



## Provider example (Terraform)
The Google provider will automatically use `GOOGLE_APPLICATION_CREDENTIALS`:
```hcl
provider "google" {
    project = "my-gcp-project-id"
    region  = "us-central1"
}
```

## Typical Terraform workflow
1. Set credentials in the same shell:
     ```
     export GOOGLE_APPLICATION_CREDENTIALS="../gcp-terraform-env-6a63398ebb87.json"
     cd terraform
     ```
2. Plan changes:
     ```
     terraform plan -out=tfplan
     ```
3. Apply changes:
     ```
     terraform apply tfplan
     ```
4. Destroy infrastructure (when needed):
     ```
     terraform destroy
     ```

## CI/CD Workflows
This repo includes automated GitHub Actions workflows:

### **CI (Pull Requests)** - `.github/workflows/ci.yml`
- Validates Terraform syntax
- Runs `terraform fmt` check
- Plans changes and comments on PR
- Blocks merge if validation fails

### **CD (Main branch)** - `.github/workflows/cd.yml`
- Validates Terraform
- Plans changes
- Applies changes automatically on merge

### **Destroy** - `.github/workflows/destroy.yml`
- Manual trigger only (via GitHub Actions UI)
- Requires confirmation text ("destroy") to prevent accidents
- Destroys all managed infrastructure

### GitHub Secrets Required
Add your service account credentials to GitHub:
1. Go to **Settings** → **Secrets and variables** → **Actions**
2. Create secret: `GCP_SA_KEY` = contents of `gcp-terraform-env-6a63398ebb87.json`
3. Workflows will authenticate automatically using this secret

## Best practices
- Use least-privilege IAM roles for the service account.
- Keep credentials outside version control and limit access.
- Consider secrets managers or workload identity for production CI/CD.
- Use absolute paths in automation to avoid path issues.

## Troubleshooting
- "Permission denied" — check service account IAM and JSON file permissions.
- "Unable to find credentials" — verify `GOOGLE_APPLICATION_CREDENTIALS` path and run `echo $GOOGLE_APPLICATION_CREDENTIALS`.

End of README.