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

## Secure the credentials
Add the JSON file to `.gitignore` and never commit it:
```
# .gitignore
../gcp-terraform-env-6a63398ebb87.json
```

## Set credentials (Linux / macOS)
In the shell where you run Terraform:
```
export GOOGLE_APPLICATION_CREDENTIALS="../gcp-terraform-env-6a63398ebb87.json"
```

PowerShell:
```
$env:GOOGLE_APPLICATION_CREDENTIALS = "../gcp-terraform-env-6a63398ebb87.json"
```

Windows CMD:
```
set GOOGLE_APPLICATION_CREDENTIALS=..\gcp-terraform-env-6a63398ebb87.json
```

Note: The path is relative to the working directory where you run Terraform. Use an absolute path for consistency if preferred.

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
     ```
2. Initialize:
     ```
     terraform init
     ```
3. Plan:
     ```
     terraform plan -out=tfplan
     ```
4. Apply:
     ```
     terraform apply tfplan
     ```
5. Destroy (when needed):
     ```
     terraform destroy
     ```

## Best practices
- Use least-privilege IAM roles for the service account.
- Keep credentials outside version control and limit access.
- Consider secrets managers or workload identity for production CI/CD.
- Use absolute paths in automation to avoid path issues.

## Troubleshooting
- "Permission denied" — check service account IAM and JSON file permissions.
- "Unable to find credentials" — verify `GOOGLE_APPLICATION_CREDENTIALS` path and run `echo $GOOGLE_APPLICATION_CREDENTIALS`.

End of README.