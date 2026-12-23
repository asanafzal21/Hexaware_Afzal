# Task 03 - INVEST Review and Story Splitting

## INVEST Criteria

INVEST is used to check whether user stories are suitable for Agile development.

- **Independent:** A story should have minimal dependencies on other stories.
- **Negotiable:** The implementation details can be discussed.
- **Valuable:** The story should provide value to the customer.
- **Estimable:** The team should be able to estimate the effort.
- **Small:** The story should be small enough to complete within a sprint.
- **Testable:** The story should have clear conditions for verification.

## INVEST Review of User Stories

| User Story | I | N | V | E | S | T |
|---|---|---|---|---|---|---|
| US01 - Customer login | Yes | Yes | Yes | Yes | Yes | Yes |
| US02 - Select policy | Yes | Yes | Yes | Yes | Yes | Yes |
| US03 - Enter incident details | Yes | Yes | Yes | Yes | Yes | Yes |
| US04 - Submit claim | Yes | Yes | Yes | Yes | Yes | Yes |
| US05 - Upload documents | Yes | Yes | Yes | Yes | Yes | Yes |
| US06 - View uploaded documents | Yes | Yes | Yes | Yes | Yes | Yes |
| US07 - Replace documents | Yes | Yes | Yes | Yes | Yes | Yes |
| US08 - View submitted claims | Yes | Yes | Yes | Yes | Yes | Yes |
| US09 - Track claim status | Yes | Yes | Yes | Yes | Yes | Yes |
| US10 - View pending reason | Yes | Yes | Yes | Yes | Yes | Yes |
| US11 - Claim approval notification | Yes | Yes | Yes | Yes | Yes | Yes |
| US12 - Claim rejection notification | Yes | Yes | Yes | Yes | Yes | Yes |
| US13 - View settlement details | Yes | Yes | Yes | Yes | Yes | Yes |
| US14 - Settlement completion notification | Yes | Yes | Yes | Yes | Yes | Yes |

## Examples of Stories That Need Improvement

### Example 1: Claim Registration

**Original Story:**

As a customer, I want to register an insurance claim with all required details and documents so that my claim can be processed.

**Problem:**

This story combines policy selection, incident entry, document submission and claim registration.

**Vertically Split Stories:**

1. As a customer, I want to select my insurance policy so that I can register a claim under the correct policy.
2. As a customer, I want to enter incident details so that the insurer understands the incident.
3. As a customer, I want to submit my claim so that the insurer can begin processing it.

### Example 2: Claim Tracking

**Original Story:**

As a customer, I want to view all claim information and updates so that I can understand the progress of my claim.

**Problem:**

This story combines different customer-visible outcomes.

**Vertically Split Stories:**

1. As a customer, I want to view my submitted claims so that I can access their details.
2. As a customer, I want to track the current status of a claim so that I know its processing progress.
3. As a customer, I want to view the reason for a pending claim so that I understand what action is required.

## Vertical Slicing Explanation

Vertical slicing divides a large requirement into smaller pieces that each deliver a usable customer-facing outcome.

Instead of dividing work into technical layers such as frontend, backend and database, each story represents a complete feature that can be developed and tested.

## Conclusion

The INVEST review helps improve the quality of user stories. Splitting large stories vertically makes the backlog easier to estimate, develop and test.
