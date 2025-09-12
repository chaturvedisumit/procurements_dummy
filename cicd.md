# CI/CD Pipeline Overview for dbt Project

## 1\. Introduction

This document provides a guide for setting up a complete Continuous Integration and Continuous Deployment (CI/CD) pipeline for our dbt project using **GitHub Actions**. The goal is to automate the testing of new changes and the deployment of our data models, ensuring a high standard of data quality and reliability.

This pipeline will automatically:

1.  **Run all dbt models and tests** on every Pull Request to validate changes.
2.  **Run all dbt models and tests** again upon merging to the `main` branch to deploy the changes to our production data warehouse.

## 2\. Prerequisites

Before you begin, ensure you have the following:

  * A GitHub repository containing your project.
  * Your complete dbt project pushed to the repository with the structure we've defined.
  * A `requirements.txt` file in the root of your repository.

## 3\. Step-by-Step Implementation

We will create a single workflow file that handles both CI and CD triggers.

### Step 1: Create the Workflow Directory

GitHub Actions requires workflow files to be in a specific directory. In the **root of your project**, create the following folder structure:

```
.github/
└── workflows/
```

### Step 2: Create the Workflow File

Inside the `.github/workflows/` directory, create a new file named `dbt_build.yml`.

### Step 3: Add the Workflow Code

Copy and paste the following code into your `dbt_build.yml` file. The comments in the file explain what each step does.

```yaml
# .github/workflows/dbt_build.yml

name: dbt Build and Test

# This workflow runs on two triggers:
# 1. On pull requests targeting the 'main' branch (for CI)
# 2. On pushes directly to the 'main' branch (for CD)
on:
  pull_request:
    branches: [ "main" ]
  push:
    branches: [ "main" ]

jobs:
  build_and_test_dbt:
    # Use the latest version of Ubuntu for our runner
    runs-on: ubuntu-latest

    steps:
      # Step 1: Check out the repository code
      - name: Check out repository
        uses: actions/checkout@v4

      # Step 2: Set up Python
      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: '3.9'

      # Step 3: Install Python dependencies from requirements.txt
      - name: Install Python dependencies
        run: pip install -r requirements.txt
      
      # Step 4: Navigate into the dbt project directory
      - name: Change to dbt project directory
        run: cd datenna_procurements
        
      # Step 5: Install dbt packages (like dbt-utils)
      - name: Install dbt packages
        # Run this command from within the dbt project folder
        run: dbt deps --profiles-dir .
        working-directory: ./datenna_procurements

      # Step 6: Run dbt build to execute models and tests
      - name: Run dbt build
        # Run the core dbt command to build all models and run all tests
        run: dbt build --profiles-dir .
        working-directory: ./datenna_procurements

```

### Step 4: Commit and Push the Workflow File

Save the `dbt_build.yml` file. Now, add it to your Git repository and push it.

```bash
# Add the new workflow file
git add .github/workflows/dbt_build.yml

# Commit the change
git commit -m "feat: Add CI/CD workflow for dbt"

# Push it to your branch and open a pull request
git push origin your-branch-name
```

Once this file is merged into your `main` branch, the GitHub Action will be active.

-----

## 4\. How It Works

This single workflow file establishes a full CI/CD process:

#### **Continuous Integration (CI):**

  * When you open a Pull Request from a feature branch to `main`, the "dbt Build and Test" action will automatically start.
  * It will run `dbt build` in a clean environment.
  * On the Pull Request page in GitHub, you will see a check that either passes (✅) or fails (❌). You can configure your repository to **block merging** if this check fails, ensuring no broken code or failing data tests ever enter the `main` branch.

#### **Continuous Deployment (CD):**

  * When the Pull Request is approved and merged into `main`, the exact same "dbt Build and Test" action is triggered again.
  * This time, because it's running on the `main` branch, it acts as your deployment. It runs `dbt build` against your production data, ensuring it is updated with the latest high-quality transformations.