CI/CD Pipeline Design
This document proposes a design for a continuous integration (CI) pipeline using GitHub Actions. The primary goal of this pipeline is to automate quality checks, ensuring that any new code committed to the repository is reliable, stylistically consistent, and does not break the data transformation logic.

Workflow Trigger
The CI workflow will be configured to automatically trigger on two events:

On push to any feature branch.

On pull request opened against the main branch.

This ensures that all changes are validated before they are considered for merging into the main codebase.

Proposed CI Jobs
The pipeline will consist of two sequential jobs. The first job must pass before the second one can begin.

1. Linting Job
Purpose: To enforce a consistent SQL code style across the project, which is critical for maintainability and collaboration.

Tool: SQLFluff, the industry-standard SQL linter.

Steps:

Check out the repository code.

Set up Python and install all project dependencies from requirements.txt.

Run the sqlfluff lint command on the datenna_procurements/models directory.

The job will fail if any linting errors are found, preventing poorly formatted code from passing the checks.

2. dbt Build Job
Purpose: To comprehensively validate the entire dbt project. This job ensures that all data models can be built successfully and that the output data passes all defined quality tests, directly enforcing our data contracts.

Steps:

Check out the repository code.

Set up Python and install dependencies.

Create the local profiles.yml file required for dbt to connect to DuckDB.

Run dbt deps --profiles-dir . to install required packages like dbt-expectations.

Run the core dbt command: dbt build --profiles-dir .. This single command will:

Run all models in the correct dependency order.

Execute all tests defined in the schema.yml files against the newly built models.

The job will fail if any model fails to build or if any data quality test fails, preventing data contract violations from being merged.

This CI pipeline provides a robust automated guardrail, ensuring that the project remains high-quality, maintainable, and that the data produced is always reliable and adheres to the agreed-upon contracts.