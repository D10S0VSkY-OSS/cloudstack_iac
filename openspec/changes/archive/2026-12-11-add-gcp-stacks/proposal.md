## Why

The repo will hold several example stacks for Cloud Stack. The first ones are for GCP,
deployable by an identity limited to Cloud Run Developer, Service Account User on the
Cloud Run runtime account, Artifact Registry Writer, VPC network rights and Cloud Functions (with its source bucket), with no fixed cost.

## What Changes

- Turn the repo into a monorepo: each stack in `stacks/<provider>_<name>/`.
- `stacks/gcp_cloudrun_hello`: Cloud Run hello world service; outputs its URL and a curl to test it.
- `stacks/gcp_cloudrun_job`: Cloud Run job that prints a greeting; outputs the command to run it.
- `stacks/gcp_vpc`: custom-mode VPC with one subnet.
- `stacks/gcp_function_hello`: Python HTTP Cloud Function (2nd gen) with its private source bucket; outputs URL and curl.
- Harden `.gitignore` for a public repo (tfvars, keys, plans).

Out of scope: moving the legacy AWS VPC at the repo root, Cloud NAT, public (unauthenticated)
access, remote state backends.

## Impact

New folders only; the root AWS example stays as is.
