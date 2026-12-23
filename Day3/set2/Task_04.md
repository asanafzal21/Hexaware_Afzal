# Task 04 - Acceptance Criteria for Claim Registration

## Introduction

Acceptance criteria define the conditions that must be satisfied for a user story to be considered complete. The Given / When / Then format describes the expected behaviour.

## US01: Customer Login

**User Story:** As a customer, I want to log in to the claims portal so that I can access my insurance account securely.

### Scenario 1: Successful Login

- **Given:** The customer has a registered account.
- **When:** The customer enters a valid username and password and clicks Login.
- **Then:** The system authenticates the customer and displays the claims dashboard.

### Scenario 2: Invalid Login

- **Given:** The customer is on the login page.
- **When:** The customer enters an incorrect username or password.
- **Then:** The system displays an appropriate error message and does not allow access.

## US02: Select Insurance Policy

**User Story:** As a customer, I want to select my insurance policy so that I can register a claim under the correct policy.

### Scenario 1: Select Valid Policy

- **Given:** The customer is logged in and has active insurance policies.
- **When:** The customer selects an active policy.
- **Then:** The system displays the selected policy details.

### Scenario 2: No Active Policy

- **Given:** The customer has no active insurance policies.
- **When:** The customer opens the policy selection page.
- **Then:** The system displays a message indicating that no active policy is available.

## US03: Enter Incident Details

**User Story:** As a customer, I want to enter incident details so that the insurance company understands what happened.

### Scenario 1: Valid Incident Details

- **Given:** The customer has selected an insurance policy.
- **When:** The customer enters the incident date, location and description.
- **Then:** The system accepts and saves the incident details.

### Scenario 2: Missing Required Information

- **Given:** The customer is entering incident details.
- **When:** The customer leaves a mandatory field empty and attempts to continue.
- **Then:** The system displays a validation message and asks the customer to complete the missing field.

## US04: Submit Claim

**User Story:** As a customer, I want to submit my claim so that the insurance company can begin processing it.

### Scenario 1: Successful Claim Submission

- **Given:** The customer has selected a policy and entered all required incident details.
- **When:** The customer clicks Submit Claim.
- **Then:** The system creates the claim and displays a unique claim reference number.

### Scenario 2: Validation Failure

- **Given:** The customer is on the claim submission page.
- **When:** The customer attempts to submit a claim with missing or invalid mandatory information.
- **Then:** The system displays validation errors, highlights the incorrect fields and prevents submission until the errors are corrected.

## Conclusion

Acceptance criteria ensure that claim registration works correctly and that customers receive clear feedback when information is missing or invalid.
