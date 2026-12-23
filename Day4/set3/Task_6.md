# Task 6 – How Automation Supports the Definition of Done

Automation helps the team maintain software quality and complete work consistently.

## 1. Unit Tests
- Automatically test individual methods and functions.
- Detect coding errors early.
- Help ensure that new changes do not break existing functionality.
- **Definition of Done:** All required unit tests pass.

## 2. Linting
- Checks code formatting and coding standards.
- Identifies issues such as unused variables and common coding mistakes.
- Keeps the code consistent and easier to maintain.
- **Definition of Done:** Code passes the team's agreed linting rules.

## 3. Build Pipeline
- Automatically builds the application.
- Runs unit tests and quality checks.
- Detects build and integration errors.
- Provides feedback when a change fails.
- **Definition of Done:** The build pipeline completes successfully.

## Automated Workflow

```text
Developer Writes Code
         |
         v
       BUILD
         |
         v
     UNIT TESTS
         |
         v
       LINTING
         |
         v
     CODE REVIEW
         |
         v
        MERGE
         |
         v
  FEATURE COMPLETED
```

## Benefits
1. Reduces manual testing effort.
2. Detects bugs early.
3. Improves code quality.
4. Speeds up development and delivery.
5. Helps the team follow the Definition of Done consistently.

Automation ensures that a feature is not marked complete until the required quality checks have passed.
