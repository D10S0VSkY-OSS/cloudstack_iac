# gcp-stacks Specification

## Purpose

TBD - created by archiving change add-gcp-stacks. Update Purpose after archive.

## Requirements

### Requirement: Stacks hold no secrets or account data
Every stack SHALL take the project from the runner's credentials and SHALL NOT contain
project IDs, account IDs, keys or state.

#### Scenario: Project from credentials
- **WHEN** a stack runs with `GOOGLE_PROJECT` set by the runner
- **THEN** it deploys into that project without any project value in the repo

### Requirement: Cloud Run hello service
`gcp_cloudrun_hello` SHALL deploy the public hello image as a Cloud Run service running as a
given runtime service account, scaling to zero, and SHALL output the service URL and a curl
command that calls it with an identity token.

#### Scenario: Test after apply
- **WHEN** the stack is applied
- **THEN** the outputs show the URL and a curl that returns the hello page for a caller with invoker rights

### Requirement: Cloud Run hello job
`gcp_cloudrun_job` SHALL create a Cloud Run job from the public sample job image running as a
given runtime service account and SHALL output the command to execute it.

#### Scenario: Run the job
- **WHEN** the output command is run
- **THEN** one execution of the job starts and finishes

### Requirement: Simple VPC
`gcp_vpc` SHALL create a custom-mode VPC with one regional subnet and Private Google Access,
with no resource that has a fixed cost.

#### Scenario: Apply and destroy
- **WHEN** the stack is applied and then destroyed
- **THEN** the network and subnet are created and removed with no leftovers

### Requirement: Python Cloud Function hello
`gcp_function_hello` SHALL deploy a Python HTTP function (2nd gen) from `src/`, scaling to zero,
with its source in a private bucket removed on destroy, and SHALL output the URL and a curl
command that calls it with an identity token.

#### Scenario: Greeting by name
- **WHEN** the output curl is run
- **THEN** the function answers `Hello, SLD!`
