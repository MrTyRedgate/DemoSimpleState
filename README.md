# DemoSimpleState

A sample Flyway project demonstrating a **state-based** SQL Server workflow with an Azure DevOps deployment pipeline.

> ⚠️ **Disclaimer:** This is a demonstration project provided for reference and learning purposes only. It is **not production-ready**. You **must** test it thoroughly in your own environment before using any part of it in a real workflow. **Use at your own risk** — no warranty, express or implied, is provided.
>
> 🤖 **AI-assisted:** Parts of this repository — including configuration, scripts, and documentation — were generated or refined with the help of AI tools. All output should be reviewed carefully before use.

## Repository structure

| Path | Purpose |
|---|---|
| `schema-model/` | Source-of-truth representation of the database schema, kept in version control. |
| `scripts/` | Helper scripts used by the project. |
| `Filter.scpf` | Redgate Compare filter file controlling which objects are included in comparisons. |
| `flyway.toml` | Flyway configuration — environments, locations, schema model, comparison options. |
| `azure-pipelines.yml` | Azure DevOps pipeline definition for build and deployment. |
| `.gitignore` | Standard ignore rules. |

## What this project demonstrates

- A **state-based** Flyway Desktop workflow (`enableMigrations = false`) where the schema model in `schema-model/` is the source of truth.
- Three target environments configured in `flyway.toml`: `build`, `test`, and `prod`, each pointing at a separate SQL Server database (`MySimpleState_build`, `MySimpleState_test`, `MySimpleState_prod`).
- Schema comparison and deployment driven by Redgate Compare, with a filter file (`Filter.scpf`) excluding unwanted objects.
- An Azure DevOps pipeline (`azure-pipelines.yml`) wiring the project into CI/CD.

## Prerequisites

Before attempting to run this project you will need:

- **SQL Server** — accessible locally or remotely. The default `flyway.toml` uses `localhost` with integrated security.
- **[Flyway](https://documentation.red-gate.com/flyway)** (Enterprise edition recommended for state-based workflows).
- **[Flyway Desktop](https://documentation.red-gate.com/fd)** if you want to edit the schema model interactively.
- **Azure DevOps** organization and project, plus an agent capable of running the pipeline, if you intend to use the included pipeline definition.
- A SQL Server **service connection** or appropriate credentials configured for your pipeline.

## Getting started

1. **Clone the repository** and open it in Flyway Desktop, or work with it directly via the Flyway CLI.
2. **Run the database creation script** in the `scripts/` folder against your SQL Server instance. This sets up the sample databases (`MySimpleState_build`, `MySimpleState_test`, `MySimpleState_prod`) used by the Flyway project. Review the script before running it — it will drop and recreate these databases.
3. **Review and update `flyway.toml`** if you need to point at a different SQL Server instance, change credentials, or rename the databases.
4. **Review the schema model** in `schema-model/` to understand the objects this project will deploy.
5. **Inspect and adapt `azure-pipelines.yml`** before importing it into Azure DevOps. Variables, agent pools, service connections, and stage gates will need to be updated for your environment.

## Azure DevOps pipeline

`azure-pipelines.yml` is provided as a **starting template only**. You should:

- Review every step of the pipeline before importing it.
- Replace any hard-coded values (server names, credentials, agent pools) with secure variables or service connections.
- Add manual approval gates and rollback procedures appropriate to your environment.
- Run the pipeline against a non-production database first and validate the deployment artefacts before promoting to production.

## Testing requirements

**Before using any part of this repository in a real environment, you must:**

- Verify the schema model matches your intended baseline.
- Run a full deploy against a sandbox SQL Server instance and confirm the resulting state.
- Exercise the pipeline end-to-end against non-production databases.
- Review the Redgate Compare options in `flyway.toml` (the `[redgateCompare.sqlserver.options.*]` blocks) and confirm they match the behaviour you expect.
- Validate that the ignore rules under `[redgateCompare.sqlserver.options.ignores]` align with your governance policies.

## Disclaimer

This repository is a **demonstration only**. It is not officially supported, comes with **no warranty**, and may not reflect current Flyway, Flyway Desktop, or Redgate Compare best practices. Anything you take from this repository — configuration, scripts, pipeline definitions, schema model — is **used entirely at your own risk**. Test thoroughly. Do not deploy anything from here directly to a production system without independent review.
